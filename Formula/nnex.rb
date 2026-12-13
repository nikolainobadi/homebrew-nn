class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.9.1/nnex-arm64.tar.gz"
      sha256 "d3ded0d60bfa8732de5c64b9155e73fa1a1ab4439eb349f2f76d9fd9db785fbe"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.9.1/nnex-x86_64.tar.gz"
      sha256 "4e9772cb5d3d3c4ba3168c1ad431061998952542f9c8bb0d4597954096986e60"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
