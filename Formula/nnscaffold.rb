class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.32.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.32.1/nnscaffold-arm64.tar.gz"
      sha256 "c62ff9c27df51bf3a152872a8c66237e7c37f676c0a897d47c86da5ddcee2ff4"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.32.1/nnscaffold-x86_64.tar.gz"
      sha256 "757e7d10fdea0968a9102bbdca0cd216ca145bfd1f791571b799371c793e05f0"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
