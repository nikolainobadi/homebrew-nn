class Nnpurge < Formula
  desc "Free disk space by clearing Xcode build data and Swift Package Manager caches"
  homepage "https://github.com/nikolainobadi/nnpurge-releases"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnpurge-releases/releases/download/0.2.0/nnpurge-arm64.tar.gz"
      sha256 "e2c62a8cd2ee942e5651f307d570d7569c08c280512614f390d58567fdc6070d"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnpurge-releases/releases/download/0.2.0/nnpurge-x86_64.tar.gz"
      sha256 "c3796132c1b09d287d0087fc409815da12c0ee720ba1f2a603e1a6416e78288d"
    end
  end

  def install
    bin.install "nnpurge"
  end

  test do
    system "#{bin}/nnpurge", "--version"
  end
end
