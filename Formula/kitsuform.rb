class Kitsuform < Formula
  desc "Declarative plan/apply governance for GitLab"
  homepage "https://hector-ae21.github.io/kitsuform-docs/"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.1/kitsuform-1.2.1-macos-arm64.tar.gz"
      sha256 "13ace8d154472be6ac391787ae11f62eba19f9828b4b333b19151d5ca134d048"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.1/kitsuform-1.2.1-macos-x64.tar.gz"
      sha256 "c73ca8653c154ea9e8306cd6dff4854d91a764bffb04128da69e5596fbead214"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.1/kitsuform-1.2.1-linux-arm64.tar.gz"
      sha256 "d6baf20a07d2a22a62f51ca722054501a6470fd91ec6715c81f1edaa863e6853"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.1/kitsuform-1.2.1-linux-x64.tar.gz"
      sha256 "7938881f4f4015b3c37f2975c5e24eb522905a864b71dd2bbe126b98cd8d5447"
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
