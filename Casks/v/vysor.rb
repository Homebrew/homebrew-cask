cask "vysor" do
  arch arm: "arm64", intel: "x64"

  version "6.0.24"
  sha256 arm:   "f2dea6ac642416c66b35bcbcfec97497dd004dc7f37ad9028fa9386b4bf21dc8",
         intel: "df0ef24135b22b2c7b75dfd95f08d6c26fce8781fd7bbb280c083dfbfa298812"

  url "https://github.com/koush/vysor.io/releases/download/v#{version}/Vysor-darwin-#{arch}-#{version}.zip"
  name "Vysor"
  desc "Mirror and control your phone"
  homepage "https://www.vysor.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Vysor.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.vysor.sfl*",
    "~/Library/Application Support/Vysor",
    "~/Library/Caches/com.electron.vysor",
    "~/Library/Caches/com.electron.vysor.ShipIt",
    "~/Library/HTTPStorages/com.electron.vysor",
    "~/Library/Preferences/com.electron.vysor.helper.plist",
    "~/Library/Preferences/com.electron.vysor.plist",
    "~/Library/Saved Application State/com.electron.vysor.savedState",
  ]
end
