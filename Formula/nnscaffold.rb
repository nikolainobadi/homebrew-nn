class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.30.0/nnscaffold-arm64.tar.gz"
      sha256 "e57610030478f042af748d12cc014003ba9e93e7978b57604ca30cbb98b67568"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.30.0/nnscaffold-x86_64.tar.gz"
      sha256 "658d1f5eb9af1221fd39d7200e97da16a8c229e6d510850fbe2a3817a99cfaeb"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
