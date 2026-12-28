cask "yosei" do
  version "0.9.36"
  sha256 "532e445f8900df95c6d2691025e33c427900549732a3e41f4b04a5a1555ad6ca"

  url "https://yosei.app/mac/updates/Yosei-#{version}.dmg"
  name "Yosei"
  desc "Remote desktop server"
  homepage "https://yosei.app/"

  livecheck do
    url "https://yosei.app/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Yosei.app"

  uninstall launchctl: "app.yosei.mac.keepalive",
            quit:      "app.yosei.mac"

  zap trash: [
    "~/Library/Caches/app.yosei.mac",
    "~/Library/HTTPStorages/app.yosei.mac",
    "~/Library/Logs/Yosei.log",
    "~/Library/Preferences/app.yosei.mac.plist",
  ]
end
