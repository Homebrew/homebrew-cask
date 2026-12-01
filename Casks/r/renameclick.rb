cask "renameclick" do
  arch arm: "arm64", intel: "x64"

  version "4.2.4"
  sha256 arm:   "a97fa7afaf69a9174e1ae03656a07285f1de42cfc01a11dcc39d47f7dcb02c99",
         intel: "7daf21e69cc239d8ded4b20425f5601f4ec3cd9d3706d54ab8dc5d5d7c45f827"

  url "https://github.com/noemaVision/renameclick/releases/download/v#{version}/RenameClick-#{version}-#{arch}.dmg"
  name "RenameClick"
  desc "Local-first AI file renamer and organiser"
  homepage "https://rename.click/"

  auto_updates true
  depends_on macos: :ventura

  app "RenameClick.app"

  uninstall quit: "com.renameclick.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.renameclick.app.sfl*",
    "~/Library/Application Support/RenameClick",
    "~/Library/Caches/com.renameclick.app",
    "~/Library/Caches/com.renameclick.app.helper",
    "~/Library/Caches/com.renameclick.app.ShipIt",
    "~/Library/HTTPStorages/com.renameclick.app",
    "~/Library/Logs/RenameClick",
    "~/Library/Logs/renameclick.log",
    "~/Library/Preferences/ByHost/com.renameclick.app.ShipIt.*.plist",
    "~/Library/Preferences/com.renameclick.app.helper.plist",
    "~/Library/Preferences/com.renameclick.app.plist",
    "~/Library/Saved Application State/com.renameclick.app.savedState",
    "~/Library/WebKit/com.renameclick.app",
  ]
end
