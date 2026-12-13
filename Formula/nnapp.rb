class Nnapp < Formula
  desc "Organize Swift projects into category folders and open them in Xcode or VS Code"
  homepage "https://github.com/nikolainobadi/nnapp-releases"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.3.0/nnapp-arm64.tar.gz"
      sha256 "f4cc4de600c42f601f14b9b9660345d39872e6c6eb3be50716e4e190de0c5104"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.3.0/nnapp-x86_64.tar.gz"
      sha256 "6246a78e822122a98b27d83276405a66878aed5809cdcea1f401c0b9d8aaee87"
    end
  end

  def install
    bin.install "nnapp"
  end

  test do
    system "#{bin}/nnapp", "--version"
  end
end
