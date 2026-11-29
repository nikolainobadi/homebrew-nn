class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.2.1/nngit-arm64.tar.gz"
      sha256 "2cd9fe85e534de46d61cc0b777d2a1379923bea267a68fb9473ae838029e8660"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.2.1/nngit-x86_64.tar.gz"
      sha256 "346d2261599f761d5f88d06b7c55409159af3ea06cde87874e7061fba0b8593a"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
