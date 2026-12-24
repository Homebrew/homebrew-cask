cask "yosei" do
  version "0.9.32"
  sha256 "67db3c1aceb5b8f4b3c90ea8d3a130d5e8083bf1e0958d5926768f78e46e78f1"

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
