class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.22.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.2/nnscaffold-arm64.tar.gz"
      sha256 "51c121f5103d2c66117100492674bef7e89b2791c2e40bbc1fcc1dfe3811b5d1"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.2/nnscaffold-x86_64.tar.gz"
      sha256 "0500409b51d96b3f18f23db650edfc8414e128d4831adc96abe1e9b62aecfff0"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
