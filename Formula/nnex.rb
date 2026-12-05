class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.8.0/nnex-arm64.tar.gz"
      sha256 "d3f89b7a0afd06c28f5f6cf2bc375e98aeab2fb78779892f4a9e400c9fc240f6"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.8.0/nnex-x86_64.tar.gz"
      sha256 "3d5742da31b3793704f47f94098494970ed9b7c5b23b146518bf46e1aeb5d9ff"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
