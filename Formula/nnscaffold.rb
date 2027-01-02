class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.37.0/nnscaffold.tar.gz"
  version "0.37.0"
  sha256 "48e9da6a642617998195cc938936fd5432e3bf6ba7d612e7d1d085f228266c44"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
