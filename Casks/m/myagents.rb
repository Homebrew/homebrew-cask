cask "myagents" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.6"
  sha256 arm:   "6bb4fd30c4abea7253705d7e36cc1860f014756a2c1ae5445a88c78738a3c9ee",
         intel: "eb9a1e94c05763a4084ddb7dcd25403b571798e2deaaa1409749b7307d49bce4"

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
