class Nnpurge < Formula
  desc "Free disk space by clearing Xcode build data and Swift Package Manager caches"
  homepage "https://github.com/nikolainobadi/nnpurge-releases"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnpurge-releases/releases/download/0.1.0/nnpurge-arm64.tar.gz"
      sha256 "6af9d0c3d240d27339ca8a644d31ddd2a67808a1e59eceffe7f6e37d26b2e4c9"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnpurge-releases/releases/download/0.1.0/nnpurge-x86_64.tar.gz"
      sha256 "05390542a9ef76f8e0899f967534a4b5b7816644769922c16cf29cf5a0aabf8e"
    end
  end

  def install
    bin.install "nnpurge"
  end

  test do
    system "#{bin}/nnpurge", "--version"
  end
end
