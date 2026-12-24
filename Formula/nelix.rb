class Nelix < Formula
  desc "Organize your life into categories, projects and tasks, and track their status"
  homepage "https://github.com/nikolainobadi/nelix-releases"
  version "0.0.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.6/nelix-arm64.tar.gz"
      sha256 "9b5e3bcc6719d4540c67b824b63fa8262a9b5caa2e46ed7e5f968bab6ab00e87"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.6/nelix-x86_64.tar.gz"
      sha256 "6773ea80a00ff2ad3642192a92e74a329d9b469aa627393f44155234ae853a1d"
    end
  end

  def install
    bin.install "nelix"
  end

  test do
    system "#{bin}/nelix", "--version"
  end
end
