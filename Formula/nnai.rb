class Nnai < Formula
  desc "Tool to manage AI agents"
  homepage "https://github.com/nikolainobadi/nnai-releases"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.4/nnai-arm64.tar.gz"
      sha256 "71d22d26425e90c4b3bd18cc6a3711349acc003e70a3153027a6c15d6d176268"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.4/nnai-x86_64.tar.gz"
      sha256 "47efd3c50ba26bb46e7a2e59408eab6fda3d7f17c22b0f2b00c24596fc6af1dc"
    end
  end

  def install
    bin.install "nnai"
  end

  test do
    system "#{bin}/nnai", "--version"
  end
end
