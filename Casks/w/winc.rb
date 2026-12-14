cask "winc" do
  arch arm: "arm64", intel: "x64"

  version "0.3.601"
  sha256 arm:   "a96ee65f45f489888e018a5a5efef870ee4f629fca5f163ee1753e329b275bda",
         intel: "58d9b0ca9154fe8b76c61f6e5584ab9b1a455b67de989cf4934c232c538a24da"

  url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-#{arch}.dmg"
  name "Winc"
  desc "Code editor"
  homepage "https://winc.si/"

  auto_updates true
  depends_on :macos

  app "winc.app"
  binary "#{appdir}/winc.app/Contents/MacOS/winc"

  uninstall quit: "com.deeix.winc"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.deeix.winc.sfl*",
    "~/Library/Application Support/winc",
    "~/Library/Caches/com.deeix.winc",
    "~/Library/Caches/winc",
    "~/Library/HTTPStorages/com.deeix.winc",
    "~/Library/Preferences/com.deeix.winc.plist",
    "~/Library/Saved Application State/com.deeix.winc.savedState",
  ]
end
