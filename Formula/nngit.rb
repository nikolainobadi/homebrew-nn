class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.3.1/nngit-arm64.tar.gz"
      sha256 "f857c06e3f1248230dacca62d16c8cae41e348416421ad43f5ea005386832f72"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.3.1/nngit-x86_64.tar.gz"
      sha256 "54eb6053bffcedf724b3068adbb28ff3d7dec7037a1f4a7cb5683718feb58b07"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
