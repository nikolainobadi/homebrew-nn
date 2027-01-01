class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.8.0/nngit.tar.gz"
  version "0.8.0"
  sha256 "eee87a79f1543d0d4865fc723e0e5504738b1fbffc3baebde78f341d0f74f364"
  license "MIT"

  depends_on arch: :arm64

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
