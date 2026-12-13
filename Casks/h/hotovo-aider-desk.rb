cask "hotovo-aider-desk" do
  arch arm: "arm64", intel: "x64"

  version "0.96.0"
  sha256 arm:   "a65983339016bf4b17d2db8fb5ee6f63a631d9dabfc479ee95fd24888cf91605",
         intel: "51440e646df0cb40c13714574cdbf2f3e84722a40b161b98d04b855356b741df"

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
