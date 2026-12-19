class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.27.0/nnscaffold-arm64.tar.gz"
      sha256 "c502ab2def2bb93aff8624fe6241d2a669ed560fd56bf066d698d557e3f87680"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.27.0/nnscaffold-x86_64.tar.gz"
      sha256 "f44f85e4a1d85c9263bcd346ae4ddfc5fbb39aa589ee4b6455895eaa8cd84258"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
