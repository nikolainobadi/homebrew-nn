class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.6.0/nnci.tar.gz"
  version "0.6.0"
  sha256 "cd2d2f8b653c9360a07d857dda72d6c479d9cb0b32bf7ac5a7c5d9d2818d99a1"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
