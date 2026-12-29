class Octoform < Formula
  desc "Declarative plan/apply governance for GitHub repositories"
  homepage "https://hector-ae21.github.io/octoform-docs/"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.0/octoform-1.6.0-macos-arm64.tar.gz"
      sha256 "065b875c58bce3337f53de99fb9f2fb6368f9622e3a3afb242a0857f23cac283"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.0/octoform-1.6.0-macos-x64.tar.gz"
      sha256 "fa3da17afe438b792996fd9cf67ef23f0b74c9be5ad15ea32153f0ea357a44e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.0/octoform-1.6.0-linux-arm64.tar.gz"
      sha256 "05e7036a3962f880c9d9475c00f90ad3fa5bf4893198376712da58150bafa73b"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.0/octoform-1.6.0-linux-x64.tar.gz"
      sha256 "9449df555b88d3bf03b6836643127a210d35838d3ba31c3bcacc22dc545ab5b7"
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
