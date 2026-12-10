class Nnai < Formula
  desc "Tool to manage AI agents"
  homepage "https://github.com/nikolainobadi/nnai-releases"
  version "0.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.5/nnai-arm64.tar.gz"
      sha256 "39ce3cb21c4bc017e1b2da4951210df7502d12d36a482b931d4db3df5c480e31"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.5/nnai-x86_64.tar.gz"
      sha256 "cb5676f129770aab15976985ee2680329ac9994484263d35c42a0359bceb830f"
    end
  end

  def install
    bin.install "nnai"
  end

  test do
    system "#{bin}/nnai", "--version"
  end
end
