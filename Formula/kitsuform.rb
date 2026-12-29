class Kitsuform < Formula
  desc "Declarative plan/apply governance for GitLab"
  homepage "https://hector-ae21.github.io/kitsuform-docs/"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.0/kitsuform-1.3.0-macos-arm64.tar.gz"
      sha256 "09055a38081ffecee097711adafec40c52c09056e447ec64ee76d42d29127d08"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.0/kitsuform-1.3.0-macos-x64.tar.gz"
      sha256 "e4a0fdbe9cfe1069d71d7334d36879dc105cd6c9f94269205c9fc5cbfee5fdb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.0/kitsuform-1.3.0-linux-arm64.tar.gz"
      sha256 "213bb5a2c4395e24b54e74f406397d2ac0a7e6566dc82178d18dc9447acc7b23"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.0/kitsuform-1.3.0-linux-x64.tar.gz"
      sha256 "6558148af1dae9daab785498bdaf6d05bdb1eb34085245c9081b2e374658456c"
    end
  end

  def install
    bin.install "kitsuform"
    prefix.install "LICENSE", "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kitsuform --version")
  end
end
