import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { copyFile, mkdtemp, readFile, rm, writeFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { test } from 'node:test';
import { fileURLToPath } from 'node:url';

import { className, compareVersions, formulaDescription, update } from '../scripts/update.mjs';

const FIXTURE = fileURLToPath(new URL('fixtures/tools.json', import.meta.url));
const README = '# x\n\n<!-- recipes:start -->\n\nNone is published yet.\n\n<!-- recipes:end -->\n\n## License\n';

function fakeRelease({ version, files, corrupt, missingSum, foreignUrl }) {
  const base = `https://github.com/hector-ae21/kitsuform/releases/download/v${version}`;
  const bodies = new Map(files.map((file) => [file, `content of ${file}`]));
  const sums = files
    .filter((file) => file !== missingSum)
    .map((file) => `${createHash('sha256').update(bodies.get(file)).digest('hex')}  ${file}`)
    .join('\n');
  bodies.set('SHA256SUMS', `${sums}\n`);
  if (corrupt) bodies.set(corrupt, 'tampered');
  const release = {
    tag_name: `v${version}`,
    assets: [...bodies.keys()].map((name) => ({
      name,
      browser_download_url: name === foreignUrl ? `https://example.com/${name}` : `${base}/${name}`,
    })),
  };
  return async (url) => {
    if (url.startsWith('https://api.github.com/')) {
      return url.includes('/kitsuform/')
        ? new Response(JSON.stringify(release))
        : new Response('', { status: 404 });
    }
    const body = url.startsWith(`${base}/`) ? bodies.get(url.slice(base.length + 1)) : undefined;
    return body === undefined ? new Response('', { status: 500 }) : new Response(body);
  };
}

async function workspace(t) {
  const root = await mkdtemp(join(tmpdir(), 'recipes-'));
  t.after(() => rm(root, { recursive: true, force: true }));
  await copyFile(FIXTURE, join(root, 'tools.json'));
  await writeFile(join(root, 'README.md'), README);
  return root;
}

async function run(root, fetch) {
  const messages = [];
  const succeeded = await update({ root, fetch, log: (message) => messages.push(message) });
  return { succeeded, messages: messages.join('\n') };
}

const RECIPE = 'Formula/kitsuform.rb';
const ARCHIVES = (version) =>
  ['macos-arm64', 'macos-x64', 'linux-arm64', 'linux-x64'].map((target) => `kitsuform-${version}-${target}.tar.gz`);
const INCOMPLETE = (version) => ARCHIVES(version).slice(1);

test('names the class and fits the description into the audit limit', () => {
  assert.equal(className('sharedgraph'), 'Sharedgraph');
  assert.equal(className('my-tool_two'), 'MyToolTwo');
  assert.equal(formulaDescription('a', 'The thing.'), 'Thing');
  assert.equal(
    formulaDescription('kitsuform', `Declarative governance: ${'x'.repeat(80)}`),
    'Declarative governance',
  );
  assert.throws(() => formulaDescription('a', 'x'.repeat(90)));
});

test('states the version in the formula', async (t) => {
  const root = await workspace(t);
  await run(root, fakeRelease({ version: '1.2.0', files: ARCHIVES('1.2.0') }));
  assert.match(await readFile(join(root, RECIPE), 'utf8'), /^  version "1\.2\.0"$/m);
});

test('rewrites a formula of the same version with other content', async (t) => {
  const root = await workspace(t);
  const fetch = fakeRelease({ version: '1.2.0', files: ARCHIVES('1.2.0') });
  await run(root, fetch);
  const expected = await readFile(join(root, RECIPE), 'utf8');
  await writeFile(join(root, RECIPE), expected.replace('  license "MIT"\n', ''));
  assert.match((await run(root, fetch)).messages, /wrote 1\.2\.0/);
  assert.equal(await readFile(join(root, RECIPE), 'utf8'), expected);
});

test('compares versions numerically', () => {
  assert.ok(compareVersions('1.10.0', '1.9.0') > 0);
  assert.equal(compareVersions('1.2.0', '1.2.0'), 0);
});

test('writes the recipe and the README table, deterministically', async (t) => {
  const root = await workspace(t);
  const fetch = fakeRelease({ version: '1.2.0', files: ARCHIVES('1.2.0') });
  assert.equal((await run(root, fetch)).succeeded, true);
  const first = await readFile(join(root, RECIPE), 'utf8');
  const readme = await readFile(join(root, 'README.md'), 'utf8');
  assert.match(readme, /\| \[`kitsuform`\]\(https:[^)]+\) \| 1\.2\.0 \|/);
  assert.match(readme, /## License/);
  const second = await run(root, fetch);
  assert.match(second.messages, /up to date/);
  assert.equal(await readFile(join(root, RECIPE), 'utf8'), first);
  assert.equal(await readFile(join(root, 'README.md'), 'utf8'), readme);
});

test('skips a release without the complete set of archives', async (t) => {
  const root = await workspace(t);
  const result = await run(root, fakeRelease({ version: '1.2.0', files: INCOMPLETE('1.2.0') }));
  assert.equal(result.succeeded, true);
  assert.match(result.messages, /lacks the complete set/);
  await assert.rejects(readFile(join(root, RECIPE)), { code: 'ENOENT' });
  assert.match(await readFile(join(root, 'README.md'), 'utf8'), /None is published yet/);
});

test('never goes back to an older version', async (t) => {
  const root = await workspace(t);
  await run(root, fakeRelease({ version: '1.10.0', files: ARCHIVES('1.10.0') }));
  const current = await readFile(join(root, RECIPE), 'utf8');
  const result = await run(root, fakeRelease({ version: '1.9.0', files: ARCHIVES('1.9.0') }));
  assert.match(result.messages, /older than 1\.10\.0/);
  assert.equal(await readFile(join(root, RECIPE), 'utf8'), current);
});

for (const [title, broken, expected] of [
  ['a hash mismatch', { corrupt: ARCHIVES('1.2.0')[0] }, /hash mismatch/],
  ['a missing checksum', { missingSum: ARCHIVES('1.2.0')[0] }, /no entry/],
  ['a foreign asset URL', { foreignUrl: ARCHIVES('1.2.0')[0] }, /unexpected URL/],
]) {
  test(`fails on ${title} and writes nothing`, async (t) => {
    const root = await workspace(t);
    const result = await run(root, fakeRelease({ version: '1.2.0', files: ARCHIVES('1.2.0'), ...broken }));
    assert.equal(result.succeeded, false);
    assert.match(result.messages, expected);
    await assert.rejects(readFile(join(root, RECIPE)), { code: 'ENOENT' });
  });
}

test('fails on a network error', async (t) => {
  const root = await workspace(t);
  const result = await run(root, async () => {
    throw new TypeError('fetch failed');
  });
  assert.equal(result.succeeded, false);
});

test('rejects a tag that is not a version', async (t) => {
  const root = await workspace(t);
  const result = await run(root, fakeRelease({ version: '1.2.0"', files: [] }));
  assert.equal(result.succeeded, false);
  assert.match(result.messages, /unexpected tag/);
});
