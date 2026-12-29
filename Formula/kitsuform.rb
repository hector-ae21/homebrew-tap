class Kitsuform < Formula
  desc "Declarative plan/apply governance for GitLab"
  homepage "https://docs.harrechea.dev/kitsuform/"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.1/kitsuform-1.3.1-macos-arm64.tar.gz"
      sha256 "b452eab61e486d33de9523d0460da4dc0f733a0fc1458f0f38c3da1680fce2b2"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.1/kitsuform-1.3.1-macos-x64.tar.gz"
      sha256 "3167a985dad336065678096427a5ac604a39eb9f43561425946f8387462da77a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.1/kitsuform-1.3.1-linux-arm64.tar.gz"
      sha256 "a4511e62e532cf8c4081542c4b40420886c83c34845873ad3d4df6e8c538ae23"
    end
    on_intel do
      url "https://github.com/hector-ae21/kitsuform/releases/download/v1.3.1/kitsuform-1.3.1-linux-x64.tar.gz"
      sha256 "a05e459c0cb1ba7959521b14fd62b3d171a5b99aaef8cfd95626e4bbc05de08d"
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
