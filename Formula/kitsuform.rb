class Kitsuform < Formula
  desc "Declarative plan/apply governance for GitLab"
  homepage "https://hector-ae21.github.io/kitsuform-docs/"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.0/kitsuform-1.2.0-macos-arm64.tar.gz"
      sha256 "65b2bbe9120b0df000ba5f2879745e812744328f1822f7b35b7402e101fd4cd3"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.0/kitsuform-1.2.0-macos-x64.tar.gz"
      sha256 "acef491900b2c5006bb7c5d876c6a004ab1d74fd8f95fe641d376941a6177204"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.0/kitsuform-1.2.0-linux-arm64.tar.gz"
      sha256 "cb6252d79d771a0fe63fee46855742dd73b453983ea90432e7727f125eefb927"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.0/kitsuform-1.2.0-linux-x64.tar.gz"
      sha256 "e051acfa8dd205f13fb2429e858d512938d8d69163e6b48a75db98c3b88f1d84"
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
