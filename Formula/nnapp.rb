class Nnapp < Formula
  desc "Organize Swift projects into category folders and open them in Xcode or VS Code"
  homepage "https://github.com/nikolainobadi/nnapp-releases"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.4.0/nnapp-arm64.tar.gz"
      sha256 "d1eb3d5c72f95f17173ec5c508e453cf0b0ba5c4f60d8645f69843b7581cff79"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.4.0/nnapp-x86_64.tar.gz"
      sha256 "6a01b26175aff8a5dcd6b35d4858f595ef445461d0600e074517ef6fa55268e3"
    end
  end

  def install
    bin.install "nnapp"
  end

  test do
    system "#{bin}/nnapp", "--version"
  end
end
