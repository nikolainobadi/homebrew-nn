class Nelix < Formula
  desc "Organize your life into categories, projects and tasks, and track their status"
  homepage "https://github.com/nikolainobadi/nelix-releases"
  version "0.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.5/nelix-arm64.tar.gz"
      sha256 "3a81a143438fb21604094dad60703ad521f035a2d2c516fab4b39bad5cc5e923"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.5/nelix-x86_64.tar.gz"
      sha256 "f3aa6aa36f4c3b705d366ab0404118d7e0c302d6ff1169e9f16aba0f4bbe8f87"
    end
  end

  def install
    bin.install "nelix"
  end

  test do
    system "#{bin}/nelix", "--version"
  end
end
