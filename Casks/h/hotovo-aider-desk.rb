cask "hotovo-aider-desk" do
  arch arm: "arm64", intel: "x64"

  version "0.95.0"
  sha256 arm:   "f28e99315c5d5acee7f9a4b04f6d54162f2bca7b46de2ede70a81ddb48ba2dfc",
         intel: "543f44472a6e7464478b02967b25661d9d690ef16602a39dae1e26c74b7d19dc"

  url "https://github.com/hotovo/aider-desk/releases/download/v#{version}/aider-desk-#{version}-macos-#{arch}.dmg"
  name "AiderDesk"
  desc "Desktop GUI for Aider AI pair programming"
  homepage "https://github.com/hotovo/aider-desk"

  auto_updates true
  depends_on macos: :ventura

  app "aider-desk.app"

  zap trash: [
    "~/.aider-desk",
    "~/Library/Application Support/aider-desk",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hotovo.aider-desk.sfl*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/eu.magiksoft.aiderdesk.sfl*",
    "~/Library/Logs/aider-desk",
    "~/Library/Preferences/com.hotovo.aider-desk.plist",
    "~/Library/Preferences/eu.magiksoft.aiderdesk.plist",
    "~/Library/Saved Application State/com.hotovo.aider-desk.savedState",
  ]
end
