class Nnex < Formula
  desc "Release automation for Swift libraries, CLI tools, macOS apps, and iOS apps"
  homepage "https://github.com/nikolainobadi/nnex-releases"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.8.1/nnex-arm64.tar.gz"
      sha256 "4e8e13c94167e053aa00d952acd74152282532a25db180e2010c90be09d87b58"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnex-releases/releases/download/0.8.1/nnex-x86_64.tar.gz"
      sha256 "3871f22e8e886786787099e19685aa1c46f17a88b32a311a7e77c69b6adcfd11"
    end
  end

  def install
    bin.install "nnex"
  end

  test do
    system "#{bin}/nnex", "--version"
  end
end
