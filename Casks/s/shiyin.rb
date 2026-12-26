cask "shiyin" do
  version "6.4.1"
  sha256 "da59ab471765f17cd58ab6a95a0e2853948a9d20b6c4f6ee200439bf7c22113c"

  url "https://github.com/juinwei7/Shiyin/releases/download/v#{version}/Shiyin-#{version}.dmg"
  name "Shiyin"
  name "拾音"
  desc "Meeting recorder with on-device transcription and AI-generated notes"
  homepage "https://shiyin.weibuilds.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Shiyin.app"

  zap trash: [
    "~/Library/Application Support/Shiyin",
    "~/Library/Caches/com.weiwei.shiyin",
    "~/Library/HTTPStorages/com.weiwei.shiyin",
    "~/Library/HTTPStorages/com.weiwei.shiyin.binarycookies",
    "~/Library/Preferences/com.weiwei.shiyin.plist",
    "~/Library/Saved Application State/com.weiwei.shiyin.savedState",
  ]
end
