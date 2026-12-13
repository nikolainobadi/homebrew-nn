class Nelix < Formula
  desc "Organize your life into categories, projects and tasks, and track their status"
  homepage "https://github.com/nikolainobadi/nelix-releases"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.4/nelix-arm64.tar.gz"
      sha256 "7de0ed2d6c2b141396e2b555fad7d0a7712f3c99a79ff002219108989ee31cf7"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.4/nelix-x86_64.tar.gz"
      sha256 "08b219610ae587f6487b3500396c3091a9e59c834628a740c02b907d964d1d40"
    end
  end

  def install
    bin.install "nelix"
  end

  test do
    system "#{bin}/nelix", "--version"
  end
end
