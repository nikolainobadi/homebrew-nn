class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.26.0/nnscaffold-arm64.tar.gz"
      sha256 "9d8bc16397dab0741730cc6e00cd4d828420225e0ed2fd6d294143846fd40d5e"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.26.0/nnscaffold-x86_64.tar.gz"
      sha256 "ff29d3d15e77618929045f183dcc4c3cd5d7d43c4e330e85968ecd79245483ca"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
