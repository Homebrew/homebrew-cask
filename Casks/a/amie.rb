cask "amie" do
  arch arm: "-arm64"

  version "261230.3.0"
  sha256 arm:   "3f35268269785b7452e480efce93cca244dde7a85ea1a201868e5568044faca0",
         intel: "08fd2ffbb25614a7088f6aad6330407147f59b686e8332ebb92ed7ca671cbd12"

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
