class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.28.0/nnscaffold-arm64.tar.gz"
      sha256 "8d7c2f2119d213badbd165df4eddcb4e2141aaf19b31be85d8b2f261a61bc849"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.28.0/nnscaffold-x86_64.tar.gz"
      sha256 "906627a9fdd192c6d467fc4c7c021d7ce3efb7ac30a0f98ccb9661d85b243a9d"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
