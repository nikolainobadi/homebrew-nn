class Nngit < Formula
  desc "Simpler Git commands with safety checks, AI commit messages, and repo activity"
  homepage "https://github.com/nikolainobadi/nngit-releases"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.3.0/nngit-arm64.tar.gz"
      sha256 "eb04cdc46ee048f09707cec01b593b523f04075ebe4c8e1630fbf02f1106b400"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nngit-releases/releases/download/0.3.0/nngit-x86_64.tar.gz"
      sha256 "58b9a5ba6769632bdb7494f01c90c022ed468be4187dcef58aebd13b952c0669"
    end
  end

  def install
    bin.install "nngit"
  end

  test do
    system "#{bin}/nngit", "--version"
  end
end
