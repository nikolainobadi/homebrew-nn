class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.7.0/nngit-arm64.tar.gz"
      sha256 "39d709949b128557e5ccc92160ca0911cb89c7ada8f00eddb3f45d0aec171609"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.7.0/nngit-x86_64.tar.gz"
      sha256 "15fd234ec014ecb03d6d13fb3bde023a6524abb83164d6649320dec3f13cceac"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
