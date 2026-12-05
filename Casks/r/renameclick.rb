cask "renameclick" do
  arch arm: "arm64", intel: "x64"

  version "4.2.5"
  sha256 arm:   "c8d9848fbe26c4b52834d7646386ee503a571546cd47c558e0d8753e3f9e4f08",
         intel: "15a81e03cf508e77c1fe59f3505bad1abc5beeb13fc1e465e0aa5d48101dd304"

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
