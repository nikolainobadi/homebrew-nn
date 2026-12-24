class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.5.0/nngit-arm64.tar.gz"
      sha256 "e7c6bc076013cd58de893ab827d09f804834898e183c509ee0582f5cb1c9be66"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.5.0/nngit-x86_64.tar.gz"
      sha256 "372b3b11218db5d9f68daedc4b8d293be62697f0f4d55389f6f1ec0d9b2a9310"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
