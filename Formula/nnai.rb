class Nnai < Formula
  desc "Tool to manage AI agents"
  homepage "https://github.com/nikolainobadi/nnai-releases"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.3/nnai-arm64.tar.gz"
      sha256 "9f0837dfff0acd13bf51615cf97237306c2f69d472ef77682c92edd445474774"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnai-releases/releases/download/0.0.3/nnai-x86_64.tar.gz"
      sha256 "6f2cbc1833fe8c873b781c2120fea663a9b93391a87c5b12c236b8f4a7904f7f"
    end
  end

  def install
    bin.install "nnai"
  end

  test do
    system "#{bin}/nnai", "--version"
  end
end
