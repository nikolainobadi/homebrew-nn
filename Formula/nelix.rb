class Nelix < Formula
  desc "Organize your life into categories, projects and tasks, and track their status"
  homepage "https://github.com/nikolainobadi/nelix-releases"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.3/nelix-arm64.tar.gz"
      sha256 "b83a0ce3cd77be36549c72e20ca1c49551648797b599160d2c1c890bdb5c28c8"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.3/nelix-x86_64.tar.gz"
      sha256 "755fa39aa9766c1721b2e37f843b4b7b742194a312a69b7ec810d7697f99bd0b"
    end
  end

  def install
    bin.install "nelix"
  end

  test do
    system "#{bin}/nelix", "--version"
  end
end
