class Nnai < Formula
  desc "Tool to manage AI agents"
  homepage "https://github.com/nikolainobadi/nnai-releases"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.2/nnai-arm64.tar.gz"
      sha256 "edcc945b252ec6edf32db4b144fe4b9cf2e55c7fca95865ee2b97a4302793651"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.2/nnai-x86_64.tar.gz"
      sha256 "048d583a5c8904a16a55f22ec8327ee74807e1ae970ebab185c2dfc669229ae6"
    end
  end

  def install
    bin.install "nnai"
  end

  test do
    system "#{bin}/nnai", "--version"
  end
end
