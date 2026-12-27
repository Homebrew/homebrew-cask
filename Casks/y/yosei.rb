cask "yosei" do
  version "0.9.34"
  sha256 "44e90ea2ae7eaf55c893a09ce942be9351bd4ab715d23de6d383af5ac586a12b"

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
