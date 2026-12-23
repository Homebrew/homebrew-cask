cask "textus" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "be11a846e59c3190bb5831d7c01a001e6cd67c14e20ef634e65d7798feb99cbb",
         intel: "2eb340019d69420deee5cb76c167ff3b93f2fd96df47ccbed430d7510c1d0002"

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
