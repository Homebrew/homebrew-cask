cask "textus" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.10"
  sha256 arm:   "d517d7f2e58095569968a69dd18c18f5dcecccc6f0353617dfdeedfd5153dc95",
         intel: "be40389157cd39f11899331ac8ba8819c32e3e677d40026966573d6e22a4e50d"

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
