class Kitsuform < Formula
  desc "Declarative plan/apply governance for GitLab"
  homepage "https://hector-ae21.github.io/kitsuform-docs/"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.2/kitsuform-1.2.2-macos-arm64.tar.gz"
      sha256 "505b96e1059f55779492723a3c2ef7b289bcab2ab5931fea54288363aa8e3818"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.2/kitsuform-1.2.2-macos-x64.tar.gz"
      sha256 "fb95e3f2f3fb41d8bb5570bda5816c567e98ff29aed4765a890a2a47af847c52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.2/kitsuform-1.2.2-linux-arm64.tar.gz"
      sha256 "3107b5244b83ca741436339b653cadac1cefede982fe98a103368e62364a5392"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.2.2/kitsuform-1.2.2-linux-x64.tar.gz"
      sha256 "19f47221b15050f142de8171ecc54d41d14f8de9cdfb008efbbdd97df0d6d8f0"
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
