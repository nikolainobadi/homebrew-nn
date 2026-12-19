class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.4.0/nngit-arm64.tar.gz"
      sha256 "19047e14976c63eab0033ecb6a71e3bf203de0b53f7c1bc8c758557fd16c35ad"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.4.0/nngit-x86_64.tar.gz"
      sha256 "7c5187bc05bd6e3c1d43aaccb4c60f5befc8442061731bb8f08e7d0df12d8707"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
