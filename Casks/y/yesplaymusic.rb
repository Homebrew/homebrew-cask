cask "yesplaymusic" do
  arch arm: "macos", intel: "macos-x64"

  version "3.1.0"
  sha256 arm:   "29e0d64f1cb042e140658c2d77e163066d45ac7f749a31f6330cceca177565b5",
         intel: "4b2a3f11d43f228ab8069dd384980fb65f8a7165aec58fbb79a21973d760a422"

  url "https://github.com/qier222/YesPlayMusic/releases/download/v#{version}/YesPlayMusic-#{version}-#{arch}.dmg"
  name "YesPlayMusic"
  desc "Music player for local files and plugin-provided sources"
  homepage "https://github.com/qier222/YesPlayMusic"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "YesPlayMusic.app"

  zap trash: [
    "~/Library/Application Support/YesPlayMusic",
    "~/Library/Caches/com.0xtangerine.yesplaymusic",
    "~/Library/Caches/YesPlayMusic",
    "~/Library/HTTPStorages/com.0xtangerine.yesplaymusic",
    "~/Library/HTTPStorages/com.0xtangerine.yesplaymusic.binarycookies",
    "~/Library/Preferences/com.0xtangerine.yesplaymusic.plist",
    "~/Library/Preferences/com.electron.yesplaymusic.plist",
    "~/Library/Saved Application State/com.0xtangerine.yesplaymusic.savedState",
    "~/Library/Saved Application State/com.electron.yesplaymusic.savedState",
  ]
end
