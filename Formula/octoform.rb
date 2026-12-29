class Octoform < Formula
  desc "Declarative plan/apply governance for GitHub repositories"
  homepage "https://hector-ae21.github.io/octoform-docs/"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.1/octoform-1.5.1-macos-arm64.tar.gz"
      sha256 "4fe32044ebb2ff49aed8e5bc690d185c134c6feccf5fb1c6e6e337a8d31cc93a"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.1/octoform-1.5.1-macos-x64.tar.gz"
      sha256 "10faa14d3df6ff9f8815a0dca8384ffae101f369354497c44d7c13f9972cd5c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.1/octoform-1.5.1-linux-arm64.tar.gz"
      sha256 "19dbc0951d6d10671635444a365b8c22702778182b40adaf5922480b9e7173fc"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.1/octoform-1.5.1-linux-x64.tar.gz"
      sha256 "24bf7c6eccc08308efce8327c59783a34ee18b6eb967258ab4cf4fa64992fe3e"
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
