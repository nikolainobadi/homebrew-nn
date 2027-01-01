class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.34.0/nnscaffold.tar.gz"
  version "0.34.0"
  sha256 "6d65ba968b2c7159cc6f8f10263c931c40f2cd6066eb6e7b6b55d4f3f8b80c06"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
