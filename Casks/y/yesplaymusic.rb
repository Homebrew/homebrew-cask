cask "yesplaymusic" do
  arch arm: "macos", intel: "macos-x64"

  version "3.1.1"
  sha256 arm:   "073b67d35dea5fff8b7a9d4cfd812a250f6f3c5a268ad382139dced9e87290bb",
         intel: "8d3ede76a04ca936bedf90de4b9d097eac27a4848a974d1a16c2623cd8b1a82a"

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
