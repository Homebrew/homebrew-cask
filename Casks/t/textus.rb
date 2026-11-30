cask "textus" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.9"
  sha256 arm:   "6257ec4f071967e13ee8ad2122db095760bec4d0881fa10c56c49e51d406d283",
         intel: "c94b12b691568ec250151ed8e0c342798375f8c4f3f96de167d4dd5116381aec"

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
