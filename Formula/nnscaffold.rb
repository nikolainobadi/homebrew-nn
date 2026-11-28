class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.19.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.19.1/nnscaffold-arm64.tar.gz"
      sha256 "63136e413d4de0895194ad7fe53ac2633860bce01873edc9cc1832df1cf7c19b"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.19.1/nnscaffold-x86_64.tar.gz"
      sha256 "578abd1d18d26b8c79b90f50d9d66437e1628f7c91559e6cf7e509d7e7a9525b"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
