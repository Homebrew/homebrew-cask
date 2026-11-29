cask "hotovo-aider-desk" do
  arch arm: "arm64", intel: "x64"

  version "0.94.0"
  sha256 arm:   "d9e130b9caf187c727fe62bdadb2707ac8ae114da43535043e370362e3a474ee",
         intel: "4b6cda7a7d086cd3a3fd00279348a8314bc7575a2db441f7b6e7c74f9e8261b0"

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
