cask "yosei" do
  version "0.9.29"
  sha256 "575cb9a1232a771df01984bd98ef89605dd17578382ec97d6597355791586587"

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
