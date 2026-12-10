cask "winc" do
  arch arm: "arm64", intel: "x64"

  version "0.2.991"
  sha256 arm:   "f766b967e6c5bb4262a84dd4ed74887eb718e1f67a3bd861513e09d42f7bc403",
         intel: "f2aeafd01650cb323cd7607d303932af5c73bb510144a49bb3b0eb67120e639f"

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
