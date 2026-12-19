class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.11.0/nnex-arm64.tar.gz"
      sha256 "ce49632fedc2827025b9fc99e5b8bed379bbf8f33ec1379abc88d2cb77b299c8"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.11.0/nnex-x86_64.tar.gz"
      sha256 "9bb175c7468b477eaf33da4595a5efffa8b6df197797860d078b6849c552aec9"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
