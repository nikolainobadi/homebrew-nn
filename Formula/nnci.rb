class Nnci < Formula
  desc "Tool to manage CI pipelines"
  homepage "https://github.com/nikolainobadi/nnci-releases"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.3.0/nnci-arm64.tar.gz"
      sha256 "0ae62a3d64810d5142abae1e43e39627a40f184e070b479caa855d12f234f8a9"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnci-releases/releases/download/0.3.0/nnci-x86_64.tar.gz"
      sha256 "ddf2f0f976e854624e3aff63acc39de6deb8e94f7e9791cea421b1d83bfaf115"
    end
  end

  def install
    bin.install "nnci"
  end

  test do
    system "#{bin}/nnci", "--version"
  end
end
