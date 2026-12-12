class Nnai < Formula
  desc "Tool to manage AI agents"
  homepage "https://github.com/nikolainobadi/nnai-releases"
  version "0.0.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.6/nnai-arm64.tar.gz"
      sha256 "cee270e8c97a4b31669b53d73035dfbe1089b31ffef3506c5051e8c16ff11ee5"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.6/nnai-x86_64.tar.gz"
      sha256 "1f91ba97070f1f36b191c2797f7d3c89e1a7dd2a24be20f5c5c9c21843d38872"
    end
  end

  def install
    bin.install "nnai"
  end

  test do
    system "#{bin}/nnai", "--version"
  end
end
