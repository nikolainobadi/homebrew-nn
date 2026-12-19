class Nnpurge < Formula
  desc "Free disk space by clearing Xcode build data and Swift Package Manager caches"
  homepage "https://github.com/nikolainobadi/nnpurge-releases"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnpurge-releases/releases/download/0.3.0/nnpurge-arm64.tar.gz"
      sha256 "9de90cd8b20d3214ada9b46623888b1f83d281a7ffbf3132c5fda0ea545a36d8"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnpurge-releases/releases/download/0.3.0/nnpurge-x86_64.tar.gz"
      sha256 "4866f0ae0ae3e456154fed9fad5b493bf459123ff8eac6662891cb9f27354a3c"
    end
  end

  def install
    bin.install "nnpurge"
  end

  test do
    system "#{bin}/nnpurge", "--version"
  end
end
