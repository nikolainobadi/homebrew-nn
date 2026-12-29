class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.33.0/nnscaffold-arm64.tar.gz"
      sha256 "7e0deb6b799f5c1db02ad6303d8cedeeded1588b67456a88b36b15abe1b2ae81"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.33.0/nnscaffold-x86_64.tar.gz"
      sha256 "1c0896e721a256c0a81e928dc45f51a0e0de0c24102da293987720a26f9e8075"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
