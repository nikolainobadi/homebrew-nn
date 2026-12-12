class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.23.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.3/nnscaffold-arm64.tar.gz"
      sha256 "68ec4c0636cc82f4bd2d26e9d9034254381de392ecdf51d10b3dcc091aaf1e3e"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.23.3/nnscaffold-x86_64.tar.gz"
      sha256 "9ca3b52c05c38efa2a0911cceee2ff7f39d3b49cc620cac9b48ca183d54ab175"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
