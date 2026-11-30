class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.22.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.1/nnscaffold-arm64.tar.gz"
      sha256 "8936be8ebcb86eb8ad763cbef3a42f65be2199430ed6bc50d8ba48cee3c43f52"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.22.1/nnscaffold-x86_64.tar.gz"
      sha256 "9a9073ca23a3fcaac0dd89db7d7c650a8c29822c6ae85e8e52789a690a9bf363"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
