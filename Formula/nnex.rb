class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.10.0/nnex-arm64.tar.gz"
      sha256 "314dc95498b69e6c66a877101974575bc0be5afdf8f70945b4debc15372c8d5e"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.10.0/nnex-x86_64.tar.gz"
      sha256 "57b721ad08bd7ae53a583caada8ae6c3948c60b6e115b9a6a924e2f5a33497f4"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
