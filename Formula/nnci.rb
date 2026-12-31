class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.5.0/nnci.tar.gz"
  version "0.5.0"
  sha256 "bbf981209d16be7876d913f54d76afd611addf67bcf7afaebb88fcbb3ab17288"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
