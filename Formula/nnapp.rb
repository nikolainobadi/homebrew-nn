class Nnapp < Formula
  desc "Organize Swift projects into category folders and open them in Xcode or VS Code"
  homepage "https://github.com/nikolainobadi/nnapp-releases"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.2.0/nnapp-arm64.tar.gz"
      sha256 "c0c94562be4f05bff16f57241016ead1ec695ebb2c029abfac77bac060b13d68"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.2.0/nnapp-x86_64.tar.gz"
      sha256 "7d1cb5f0ff77353f7ec5e2b61ba88e3f103615c3db19c724dcc150149ecd1a3c"
    end
  end

  def install
    bin.install "nnapp"
  end

  test do
    system "#{bin}/nnapp", "--version"
  end
end
