class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.1.0/nnci-arm64.tar.gz"
      sha256 "3c9153cee04fb9dc8f7bcd7991950de52cb62c12789416681e84039336b54120"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.1.0/nnci-x86_64.tar.gz"
      sha256 "6b2d7adc6bb8611120eba0759a63e137b5bc58b1dd19b724ee984fb29997a1a2"
    end
  end

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
