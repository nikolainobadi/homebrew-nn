class Nnapp < Formula
  desc "Organize Swift projects into category folders and open them in Xcode or VS Code"
  homepage "https://github.com/nikolainobadi/nnapp-releases"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.4.1/nnapp-arm64.tar.gz"
      sha256 "d1ab129648ecec7479ea964fa58d6fccfe082e681b38987ab6e51ba15ec8ed5a"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnapp-releases/releases/download/0.4.1/nnapp-x86_64.tar.gz"
      sha256 "44784acee292f4ac2aa54dd052d8841b4d536b59ac65f23fd66196973496d311"
    end
  end

  def install
    bin.install "nnapp"
  end

  test do
    system "#{bin}/nnapp", "--version"
  end
end
