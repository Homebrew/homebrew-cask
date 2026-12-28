cask "myagents" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.5"
  sha256 arm:   "b7f9e9d667d5a3d2d3b43cdc19de47122dce3ee44f7c5d0a4c7237f5b51c44c8",
         intel: "347a925188255007446fcad330fb31d88dbdcee96b6b309553b2f812d95a9b55"

  url "https://github.com/hAcKlyc/MyAgents/releases/download/v#{version}/MyAgents_#{version}_#{arch}.dmg"
  name "MyAgents"
  desc "AI assistant and task automation workbench"
  homepage "https://myagents.io/"

  auto_updates true
  depends_on macos: :ventura

  app "MyAgents.app"

  uninstall quit: "com.myagents.app"

  zap trash: [
        "~/Library/Application Support/com.myagents.app",
        "~/Library/Caches/com.myagents.app",
        "~/Library/HTTPStorages/com.myagents.app.binarycookies",
        "~/Library/LaunchAgents/MyAgents.plist",
        "~/Library/Logs/com.myagents.app",
        "~/Library/Preferences/com.myagents.app.plist",
        "~/Library/Saved Application State/com.myagents.app.savedState",
        "~/Library/WebKit/com.myagents.app",
      ],
      rmdir: "~/.myagents"
end
