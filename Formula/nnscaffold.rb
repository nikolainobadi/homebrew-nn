class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.29.0/nnscaffold-arm64.tar.gz"
      sha256 "e0735cf1a97a2e0298f586b60fa051ab706ee70a5d5aed915672aef30068cdf1"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.29.0/nnscaffold-x86_64.tar.gz"
      sha256 "c3c46799c57eaa949926c36c79a720d672589ace0190a8b98e095e0e207f8754"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
