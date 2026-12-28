cask "textus" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.2"
  sha256 arm:   "28e83b7c5b94d620152a6309c0f9a95a7abcc3e2e7da155278f2c6da049aa51a",
         intel: "564a543bef5ed61f17f03d97fff7b54ee6d6e22e97bd484b6bf652fd0423b069"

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
