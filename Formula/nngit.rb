class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.6.0/nngit-arm64.tar.gz"
      sha256 "1c3448c81f84906c0a9de0d9b3de4ce6891e380a5dacdbafa8c9328b571303c6"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.6.0/nngit-x86_64.tar.gz"
      sha256 "bbd2a6e5459995dee850908d987e963336a28219edb0d0f0cc9d7d2d4cf2d287"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
