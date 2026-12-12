class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.23.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.2/nnscaffold-arm64.tar.gz"
      sha256 "45a715221c7fb235ffdbe9f3ba140aa959b9ab39525d7b496871f0eb4613063e"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.2/nnscaffold-x86_64.tar.gz"
      sha256 "3a52fd2953f2a203b9fd35b02995731202cca8a74802f34f9ca0a69fed5d9cde"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
