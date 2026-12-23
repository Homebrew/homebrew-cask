cask "textus" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.1"
  sha256 arm:   "6ce1fb31dedc67c632229006d4d8a8490acf425ec5a9120e16e708630e794777",
         intel: "c5d06604c10a412c8caf76d85285258b741634ff358159d585a7a8c3e6b365dc"

  url "https://github.com/CatVinci-Studio/Textus/releases/download/v#{version}/Textus_#{version}_#{arch}.dmg"
  name "Textus"
  desc "Writing environment for Markdown with AI writing tools"
  homepage "https://textus.md/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Textus.app"

  zap trash: [
    "~/Library/Application Support/com.catvinci.textus",
    "~/Library/Caches/com.catvinci.textus",
    "~/Library/Preferences/com.catvinci.textus.plist",
    "~/Library/Saved Application State/com.catvinci.textus.savedState",
    "~/Library/WebKit/com.catvinci.textus",
  ]
end
