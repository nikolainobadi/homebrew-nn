class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.36.0/nnscaffold.tar.gz"
  version "0.36.0"
  sha256 "d3364b0d3ae98a58582bb0cfc199b152cc0129b2b8e1400c60c8c00834b77885"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
