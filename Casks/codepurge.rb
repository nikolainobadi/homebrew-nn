cask "codepurge" do
  version "0.1.0"
  sha256 "31c8a7fe9a11dcab02dffdad9123b0d7e3985941c6297048bbc439826d3a6933"

  url "https://github.com/nikolainobadi/CodePurge-releases/releases/download/0.1.0/CodePurge-0.1.0.zip"
  name "CodePurge"
  desc "Free disk space by deleting stale Xcode derived data and SwiftPM caches"
  homepage "https://github.com/nikolainobadi/CodePurge-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "CodePurge.app"
end
