class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.22.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.3/nnscaffold-arm64.tar.gz"
      sha256 "52c998bbf31049d3ac2221d491bcad5bdd57b6ba3bc23f7dcb7b47fdc7c45889"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.3/nnscaffold-x86_64.tar.gz"
      sha256 "37fa22a2c51c267a8e2e873605a1a5aa4374c2f56ec91b6da9881054a9c9c163"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
