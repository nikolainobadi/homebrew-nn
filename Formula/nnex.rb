class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.14.0/nnex-arm64.tar.gz"
      sha256 "5844acb68fc3af3ba60c3e6c262a46f4431c25f02eed681abaf6cf6c844b9e6e"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.14.0/nnex-x86_64.tar.gz"
      sha256 "4c643bd763f51f014b8002f83870a0ae9d3d27c2126bc7e5e40df182efa09e07"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
