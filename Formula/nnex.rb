class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.13.0/nnex.tar.gz"
  version "0.13.0"
  sha256 "f92f8e795df7a4cca2778915a44a5a307a24638a97432ef2fee8ece4ddc0db32"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
