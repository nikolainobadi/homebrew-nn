class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.5.1/nngit-arm64.tar.gz"
      sha256 "91594e04320ba612c738f4d1f22dfb5d04848a151876e35bbcda0ae97c3f1eee"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.5.1/nngit-x86_64.tar.gz"
      sha256 "a9279444b48e3321a5c52eab3ae855c71d18a2653dfd8a93aacf96f504c6bc71"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
