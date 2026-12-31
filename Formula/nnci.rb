class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.7.0/nnci.tar.gz"
  version "0.7.0"
  sha256 "2c963834884cce917e0e7258ca6451c647286152577c76ab2d9e4e076bf9f23e"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
