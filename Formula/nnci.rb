class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.2.0/nnci-arm64.tar.gz"
      sha256 "f056b5379f1ca0817d4c4b322b188175761afb0560fc6cdb21970473a9050673"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.2.0/nnci-x86_64.tar.gz"
      sha256 "d9a7fe0b0b8ba8791ddae2e4176202c7c3586e53848b93edf93f39b3ba34ab74"
    end
  end

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
