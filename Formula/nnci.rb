class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.8.0/nnci.tar.gz"
  version "0.8.0"
  sha256 "2f312bcc848d5dd1ab758166656d59da3396e9fb371044829fc3ac9d9c378e28"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
