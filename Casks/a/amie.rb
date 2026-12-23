cask "amie" do
  arch arm: "-arm64"

  version "261223.1.0"
  sha256 arm:   "4af50f7e1161a3d89216197f603f4428596e02164452459f44c570bb76386df0",
         intel: "70baee573638a963a8ec5d9386dbe9ed375336eea302d36a4eb6955d504a0b6f"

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
