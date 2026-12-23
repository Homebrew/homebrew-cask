cask "khua" do
  version "0.9.0"
  sha256 "05672c65ffbfc81e24dec3d495bd1e7bcf1fd7c5b8adb68de1a3914c908c5a7d"

  url "https://github.com/nake13/khuaplayer/releases/download/v#{version}/Khua-#{version}.dmg"
  name "Khua Player"
  desc "Video player"
  homepage "https://khua.app/"

  livecheck do
    url "https://khua.app/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Khua.app"

  zap trash: [
    "~/Library/Application Scripts/app.khuaplayer.KhuaPlayer.QuickLook",
    "~/Library/Caches/app.khuaplayer.KhuaPlayer",
    "~/Library/Containers/app.khuaplayer.KhuaPlayer.QuickLook",
    "~/Library/HTTPStorages/app.khuaplayer.KhuaPlayer",
    "~/Library/Logs/KhuaPlayer",
    "~/Library/Preferences/app.khuaplayer.KhuaPlayer.plist",
  ]
end
