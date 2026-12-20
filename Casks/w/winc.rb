cask "winc" do
  arch arm: "arm64", intel: "x64"

  version "0.3.978"
  sha256 arm:   "8b30ba5c13c47a6b75e1e265bba574e30e8e88a1bbf92bbe4e8af36f3492ae76",
         intel: "f632b5cffd42efa38af228ea98e3744e7cea0c419b3d3d67d35c3c6854f2e0af"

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
