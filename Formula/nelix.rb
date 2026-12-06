class Nelix < Formula
  desc "Organize your life into categories, projects and tasks, and track their status"
  homepage "https://github.com/nikolainobadi/nelix-releases"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.2/nelix-arm64.tar.gz"
      sha256 "b786933bbbb1a186c351475c975b6bc1419720b22bb8a622061b0ee311e2239b"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nelix-releases/releases/download/0.0.2/nelix-x86_64.tar.gz"
      sha256 "44f760102148c6e7350cbf7cc745d39b0da4aa712897051bb362ed9db8b28ee4"
    end
  end

  def install
    bin.install "nelix"
  end

  test do
    system "#{bin}/nelix", "--version"
  end
end
