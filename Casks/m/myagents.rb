cask "myagents" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.4"
  sha256 arm:   "cfd5d6af73dc5e3091ab86b113430a03eb7e6ad184794649d6ecc6867295b917",
         intel: "8a2cbf05cd50a1b31a67ee2c9d00540e5cc278626ed5e3e04ad4dfc74ee6e23a"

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
