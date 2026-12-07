class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.23.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.1/nnscaffold-arm64.tar.gz"
      sha256 "da890d05432ff78f2377040d446269f1cfcb171e19fbf673d19b92e36776d8fa"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.1/nnscaffold-x86_64.tar.gz"
      sha256 "60cabd0596936a86ebe5d9859d6e3eafe2772ef275ed88f6b1bff6ce512ea4bd"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
