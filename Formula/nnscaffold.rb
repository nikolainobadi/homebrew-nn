class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.21.0/nnscaffold-arm64.tar.gz"
      sha256 "3c1f776729ac618395afcc1e9b81d5779fdf627a35fcf559c0255301199a64bf"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.21.0/nnscaffold-x86_64.tar.gz"
      sha256 "645883d4253fe232307ca577cc88a082a584945383afbe7ccb99d1bd75a02831"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
