cask "renameclick" do
  arch arm: "arm64", intel: "x64"

  version "5.0.0"
  sha256 arm:   "aecbfbd889eb1a271c733b869f3041291a9f0ab6799c36c85edfcdce698ecc0b",
         intel: "418b5382dd1ef092998a048b260c8125a8cfe959a31acd8d5bbaf574f041842d"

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
