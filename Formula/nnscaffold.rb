class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.31.0/nnscaffold-arm64.tar.gz"
      sha256 "1633bcb7e3227345f21ffb5e75e3e56e7d65a2251b206ad24436baf877fe674f"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.31.0/nnscaffold-x86_64.tar.gz"
      sha256 "c255906325b379e87435120376cb919bf12665472385133e3a47ea27e6e4e75c"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
