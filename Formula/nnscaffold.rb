class Nnscaffold < Formula
  desc "Deterministic code generation for swift projects"
  homepage "https://github.com/nikolainobadi/nnscaffold-releases"
  version "0.26.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.26.1/nnscaffold-arm64.tar.gz"
      sha256 "9881e74b3655b495bd97dc333eebb563cda19631fe0cd8af730a300e2977b886"
    end

    on_intel do
      url "https://github.com/nikolainobadi/nnscaffold-releases/releases/download/0.26.1/nnscaffold-x86_64.tar.gz"
      sha256 "37792b994a9023cbdda70bab201aa8113710197a9f5ce5881f57172a0020a4b0"
    end
  end

  def install
    bin.install "nnscaffold"
  end

  test do
    system "#{bin}/nnscaffold", "--version"
  end
end
