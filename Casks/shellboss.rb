cask "shellboss" do
  version "0.13.1"
  sha256 "caf0fec1bbf3b6c0cb54ae9379f09c9cf5b8a70ce096f02f1ea8819af7eaca8d"

  url "https://github.com/nikolainobadi/ShellBoss-releases/releases/download/0.13.1/ShellBoss-0.13.1.zip"
  name "ShellBoss"
  desc "Tabbed terminal with per-tab todos, saved files and Claude Code integration"
  homepage "https://github.com/nikolainobadi/ShellBoss-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "ShellBoss.app"
end
