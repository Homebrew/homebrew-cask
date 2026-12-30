cask "textus" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.3"
  sha256 arm:   "fb653aa8fb9f17252a2cda3ceef786552ada341bff4544f77a811a4dd2cd126b",
         intel: "6a945c198c6aadaf57963e1f965216cf3e854b73889d6fa1bf71b48bd0365502"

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
