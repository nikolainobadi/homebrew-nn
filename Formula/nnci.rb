class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.4.0/nnci-arm64.tar.gz"
      sha256 "852bcf84e9c2bb1c5aa56e40877457dcb4827aa05cdfeaa9dc4247618430582c"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.4.0/nnci-x86_64.tar.gz"
      sha256 "954eefdf543d0a1c81c93b06cad4a9effad9a8f65c1a889e6f12e36e32f2e584"
    end
  end

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
