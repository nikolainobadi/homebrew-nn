class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.0/nnscaffold-arm64.tar.gz"
      sha256 "f73849e430131025672408b2520e5f31955c85d87673bd8036ee9150f7a09ae2"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.0/nnscaffold-x86_64.tar.gz"
      sha256 "6eb1cde432c1f981035f3f6cd9348cdcea1162078f3c62d202e225ab41bf12a2"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
