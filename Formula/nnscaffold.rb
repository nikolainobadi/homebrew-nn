class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.19.0/nnscaffold-arm64.tar.gz"
      sha256 "ca7fa5da8bed064f3253980f966d28da97a6c87b0ec03eb7148cd6537471728a"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.19.0/nnscaffold-x86_64.tar.gz"
      sha256 "92b0d58a3eda755148aac2e1a30971801e04d2634389162b5bf438d927775343"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
