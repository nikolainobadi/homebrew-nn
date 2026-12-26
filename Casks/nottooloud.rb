cask "nottooloud" do
  version "0.11.0"
  sha256 "b99c3d1e46793ca57cf51e12e69cc8e4aa700d382f17b02d6a072fcd610c1768"

  url "https://github.com/nikolainobadi/NotTooLoud-releases/releases/download/0.11.0/NotTooLoud-0.11.0.zip"
  name "NotTooLoud"
  desc "Remote control for volume, media, keyboard and cursor from your iPhone"
  homepage "https://github.com/nikolainobadi/NotTooLoud-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "NotTooLoud.app"
end
