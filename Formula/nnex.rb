class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.7.0/nnex-arm64.tar.gz"
      sha256 "0b6906961358572f36ee20c87e56448f56ded8ccd155d71ff47e867c6cc18e0e"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.7.0/nnex-x86_64.tar.gz"
      sha256 "8dd1e0fea87d7ded6609fd8a395ea509e4542290f21c1104a1dbb6837c697e48"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
