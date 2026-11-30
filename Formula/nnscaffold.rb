class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.22.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.4/nnscaffold-arm64.tar.gz"
      sha256 "046bda3f26cf243bf1660236bdc502baaaa1ca5bfe1446bd56796c378ae853cf"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.4/nnscaffold-x86_64.tar.gz"
      sha256 "92fb0a8b74e7dcb50548f41b73083d03cd886bdabdbeec6ecbdaea5f9b60705e"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
