cask "textus" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.11"
  sha256 arm:   "94fe942d85b1c5f4fccdf7cccccb3ef0093ec605f3537dd55deaf5840487c26d",
         intel: "ff3a20462176ba3533121ddcf8c7657b07431484e953a7253f187d901b54966c"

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
