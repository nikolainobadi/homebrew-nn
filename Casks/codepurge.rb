cask "codepurge" do
  version "0.1.1"
  sha256 "3176e005cb49ce264913aba22fe0057cf3ad4638aec341b84833db08eff4961e"

  url "https://github.com/nikolainobadi/CodePurge-releases/releases/download/0.1.1/CodePurge-0.1.1.zip"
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
