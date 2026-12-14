class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.24.0/nnscaffold-arm64.tar.gz"
      sha256 "e02824a6de777fe2e62f800423c9d026131aa21c25fd8af859e1acc59f9e2bef"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.24.0/nnscaffold-x86_64.tar.gz"
      sha256 "b7d57a6d833328485adb292117c3035339a949ee0713cc93dae4afd508f0d297"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
