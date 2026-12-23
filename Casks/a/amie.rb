cask "amie" do
  arch arm: "-arm64"

  version "261216.0.0"
  sha256 arm:   "d474e2692e2dd901f341921e37375b1fbd01e197c952b38a5a97cfeb5f0e8735",
         intel: "e8574593fd8354509932b54c8008f5c681e32f68e64c922dbeeb8ab78514e62d"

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
