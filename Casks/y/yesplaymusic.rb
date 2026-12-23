cask "yesplaymusic" do
  arch arm: "macos", intel: "macos-x64"

  version "3.2.0"
  sha256 arm:   "a8297a365615461a9e10579e3710f705db252de01f3a5b4cb8127417c927bb64",
         intel: "6bc102cb580f16bf95e7386310a4cc4e2d5a8db777188d92dfbcfeb3cf4238f0"

  url "https://github.com/qier222/YesPlayMusic/releases/download/v#{version}/YesPlayMusic-#{version}-#{arch}.dmg"
  name "YesPlayMusic"
  desc "Music player for local files and plugin-provided sources"
  homepage "https://github.com/qier222/YesPlayMusic"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "YesPlayMusic.app"

  zap trash: [
    "~/Library/Application Support/YesPlayMusic",
    "~/Library/Application Support/YesPlayMusic-go",
    "~/Library/Caches/com.0xtangerine.yesplaymusic",
    "~/Library/Caches/YesPlayMusic",
    "~/Library/Caches/YesPlayMusic-go",
    "~/Library/HTTPStorages/com.0xtangerine.yesplaymusic",
    "~/Library/HTTPStorages/com.0xtangerine.yesplaymusic.binarycookies",
    "~/Library/Preferences/com.0xtangerine.yesplaymusic.plist",
    "~/Library/Preferences/com.electron.yesplaymusic.plist",
    "~/Library/Saved Application State/com.0xtangerine.yesplaymusic.savedState",
    "~/Library/Saved Application State/com.electron.yesplaymusic.savedState",
  ]
end
