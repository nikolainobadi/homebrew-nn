class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.25.0/nnscaffold-arm64.tar.gz"
      sha256 "5cf543dd23cd5aa88c92e51578fd63c18044a25f3468c5139f8add5003c52dd3"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.25.0/nnscaffold-x86_64.tar.gz"
      sha256 "1996db2a455b0eee8cf23c3f89abdcc14cb0e79060d96ab60581a8066ae3c788"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
