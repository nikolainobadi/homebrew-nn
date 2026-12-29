class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.32.0/nnscaffold-arm64.tar.gz"
      sha256 "a0b9942cff1c7ca49d1657d4abf6d790ee25aa059cdfa8b8206d44a500163db8"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.32.0/nnscaffold-x86_64.tar.gz"
      sha256 "709e9dec0f2b71af452eaab55d25c37b207c4eaf1c562777773c2deb13493bbf"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
