class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.9.0/nnex-arm64.tar.gz"
      sha256 "6e3f63d04d34ec3fdd77958e7f944e600edbb20543f20664fc1723d49720cc9b"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.9.0/nnex-x86_64.tar.gz"
      sha256 "23e7da91e59a35ce720ef61e4b75337bcbdde3e840c973c20100f972f60980f6"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
