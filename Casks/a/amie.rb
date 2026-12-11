cask "amie" do
  arch arm: "-arm64"

  version "261210.0.0"
  sha256 arm:   "f60245af2d611e125c72f86311ff55e41b22fa9bbf076c3de12ba5800425055a",
         intel: "cb795fe90c182e89a329dcc55793865189e5d1aea092a33d9565cb22dac786e3"

  url "https://github.com/amieso/electron-releases/releases/download/v#{version}/Amie-#{version}#{arch}-mac.zip"
  name "Amie"
  desc "Calendar and task manager"
  homepage "https://amie.so/"

  auto_updates true
  depends_on macos: :monterey

  app "Amie.app"

  zap trash: [
    "~/Library/Application Support/amie-desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/so.amie.electron-app.sfl*",
    "~/Library/Caches/amie-desktop",
    "~/Library/Logs/amie-desktop",
    "~/Library/Preferences/so.amie.electron-app.plist",
    "~/Library/Saved Application State/so.amie.electron-app.savedState",
  ]
end
