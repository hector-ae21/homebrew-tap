class Sharedgraph < Formula
  desc "Share the code graph of a project through Git"
  homepage "https://hector-ae21.github.io/ai_sharedgraph-docs/"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.0/sharedgraph-1.3.0-macos-arm64.tar.gz"
      sha256 "6d1d2a7b7b77d4d9811555b9b68054806d95779e6ed5d7523d6b2dffca382944"
    end
    on_intel do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.0/sharedgraph-1.3.0-macos-x64.tar.gz"
      sha256 "742f581c5116a39774bc35098a6b81f38f4f047f8eb5e10802129cf87852be54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.0/sharedgraph-1.3.0-linux-arm64.tar.gz"
      sha256 "38075959e3e95fcc913fa11725fbe444b43f011802c81aa2e93bdedc78e9e596"
    end
    on_intel do
      url "https://github.com/hector-ae21/ai_sharedgraph/releases/download/v1.3.0/sharedgraph-1.3.0-linux-x64.tar.gz"
      sha256 "d11df6a59fc095c58b6df83229b0d4736a2da41995ad682632b4f898d1c0eeb2"
    end
  end

  def install
    bin.install "sharedgraph"
    prefix.install "LICENSE", "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sharedgraph --version")
  end
end
