class Octoform < Formula
  desc "Declarative plan/apply governance for GitHub repositories"
  homepage "https://hector-ae21.github.io/octoform-docs/"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.0/octoform-1.5.0-macos-arm64.tar.gz"
      sha256 "4852f0a1bcb352fe4f6120e917a2748f63d1ceb371ade4153d0b6c25a9112470"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.0/octoform-1.5.0-macos-x64.tar.gz"
      sha256 "cbfb9924473a4c2f0b6c639117fc88f0ac027693176242b7366b66dade331202"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.0/octoform-1.5.0-linux-arm64.tar.gz"
      sha256 "78ac9fcbb2e958dec14c34565897c059870f17e7ebad1df8d0a1450d016e36a8"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.5.0/octoform-1.5.0-linux-x64.tar.gz"
      sha256 "05ff62ba99b2c972779ee40f77fe511221f6e81363f6ed1320f680741cd96536"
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
