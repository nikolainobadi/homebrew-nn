class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.20.0/nnscaffold-arm64.tar.gz"
      sha256 "461313c65e2deaec82fd0d8292ea18ec9efbf48050d9eee3714fa16f80dfe5a7"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.20.0/nnscaffold-x86_64.tar.gz"
      sha256 "1e7886ce337d6f03f6525029c6f3750493256ee956b457b06c7bb9cc8b37461e"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
