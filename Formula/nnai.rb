class Nnai < Formula
  desc "Tool to manage AI agents"
  homepage "https://github.com/nikolainobadi/nnai-releases"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.1.0/nnai-arm64.tar.gz"
      sha256 "b533b65c11eb0ff4ae82c0d550595ddb3794768b82d8af7cd50394bfc23a1734"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.1.0/nnai-x86_64.tar.gz"
      sha256 "a5e426d3a426e5644edead91726645a64642027c00726a6215f3262e6f1b4470"
    end
  end

  def install
    bin.install "nnai"
  end

  test do
    system "#{bin}/nnai", "--version"
  end
end
