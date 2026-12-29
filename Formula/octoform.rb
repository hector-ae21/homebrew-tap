class Octoform < Formula
  desc "Declarative plan/apply governance for GitHub repositories"
  homepage "https://hector-ae21.github.io/octoform-docs/"
  version "1.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.2/octoform-1.5.2-macos-arm64.tar.gz"
      sha256 "22a5a142d13fe49b2262836ee2a117cee37ff677d1e1dc6ccf04125562dad39c"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.2/octoform-1.5.2-macos-x64.tar.gz"
      sha256 "71bd269da42ba28471cb487d8833e73160a2b6ac7fa025c828a24c2cadd5d011"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.2/octoform-1.5.2-linux-arm64.tar.gz"
      sha256 "cacc12cd32bcaed31ce53d37c485310014b4b981262b273a013757c5b38b7287"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.2/octoform-1.5.2-linux-x64.tar.gz"
      sha256 "a9fa73e0adc3a0eb3d147583d2b4182912e3334637125793b0f04134c102b96a"
    end
  end

  def install
    bin.install "octoform"
    prefix.install "LICENSE", "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octoform --version")
  end
end
