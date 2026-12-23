cask "myagents" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.3"
  sha256 arm:   "43d3087896de5af5ae20006af3ee5a9dfe67c0f447be28ab0314d736c21d94c3",
         intel: "42967f27326b426b5122083c8977132e6ba8628f318c7de6d14f30795588437a"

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
