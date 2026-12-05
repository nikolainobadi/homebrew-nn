class Nelix < Formula
  desc "Organize your life into categories, projects and tasks, and track their status"
  homepage "https://github.com/nikolainobadi/nelix-releases"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.1/nelix-arm64.tar.gz"
      sha256 "b6ba15fb0ee59b1074e5cf93b0a9c312733c00d935fa5b5f93466edc740e95b3"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.1/nelix-x86_64.tar.gz"
      sha256 "fca44a7767d40dbe53d262ffbd514b63efcadb9dc34d731b95d26a559fddc297"
    end
  end

  def install
    bin.install "nelix"
  end

  test do
    system "#{bin}/nelix", "--version"
  end
end
