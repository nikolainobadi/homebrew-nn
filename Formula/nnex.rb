class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.12.0/nnex-arm64.tar.gz"
      sha256 "94511a8b7fa86cb7e1bcf9b3f9fc5011c9a17f54f86ca724acc6590e9bb4852b"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.12.0/nnex-x86_64.tar.gz"
      sha256 "c187e772a10baa6fcf46441f14fc7ccf2353daca166e24c5b30538ce7e3e4856"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
