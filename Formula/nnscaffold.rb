class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.35.0/nnscaffold.tar.gz"
  version "0.35.0"
  sha256 "a204335ee456e5ce57aeeda10d1e538fc7a0e08c3d045c2e200eae2191e24d5e"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
