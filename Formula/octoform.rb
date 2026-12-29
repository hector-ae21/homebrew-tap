class Octoform < Formula
  desc "Declarative plan/apply governance for GitHub repositories"
  homepage "https://docs.harrechea.dev/octoform/"
  version "1.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.1/octoform-1.6.1-macos-arm64.tar.gz"
      sha256 "3aff00f725f49785105e9b5260d6891a26f6f5577d272410af011435166c6306"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.1/octoform-1.6.1-macos-x64.tar.gz"
      sha256 "c4d5ac771f0ead2df76ce1ceb2226cfdb2c4c71fccee4162f0fa4f70e1677544"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.1/octoform-1.6.1-linux-arm64.tar.gz"
      sha256 "14a75bcb33037d28a5e187c1743a7ee93d95b7cb8cf5512d88ea19ce51661e47"
    end
    on_intel do
      url "https://github.com/hector-ae21/octoform/releases/download/v1.6.1/octoform-1.6.1-linux-x64.tar.gz"
      sha256 "760bcde4a44a9bc8c777d1fd7483aa6bfaef340af090150065917f3c73a675bf"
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
