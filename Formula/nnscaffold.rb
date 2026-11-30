class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.0/nnscaffold-arm64.tar.gz"
      sha256 "d0def3d43f9b1c6a8b63d659066658c5ee29cc8a67e5ea513cd279d4971f8cbd"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.0/nnscaffold-x86_64.tar.gz"
      sha256 "7604b67a6d93e0dcfeb6013a500dc7bb2d17f2b4a6da13f738730167160c5b12"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
