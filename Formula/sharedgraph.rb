class Sharedgraph < Formula
  desc "Share the code graph of a project through Git"
  homepage "https://docs.harrechea.dev/sharedgraph/"
  version "1.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.1/sharedgraph-1.3.1-macos-arm64.tar.gz"
      sha256 "f38ae6a2f9241c07479dd9a25dd86f144839f9c767395ac812e63c0b5d62f0c3"
    end
    on_intel do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.1/sharedgraph-1.3.1-macos-x64.tar.gz"
      sha256 "5af598e2c129aac67a0ec3c7508a9e084fe986d77005e97bcaeb446a388ab26f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.1/sharedgraph-1.3.1-linux-arm64.tar.gz"
      sha256 "5106362ed088b371997f8fe745254092c2e919c8defa67d8c6848824193b83e9"
    end
    on_intel do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.1/sharedgraph-1.3.1-linux-x64.tar.gz"
      sha256 "6afe03a6f7da67084e71d56ecba8a2869a4021e7fb5a7bc72174affdc15cd781"
    end
  end

  def install
    bin.install "sharedgraph"
    prefix.install "LICENSE", "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sharedgraph --version")
  end
end
