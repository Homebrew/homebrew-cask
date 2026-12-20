cask "yosei" do
  version "0.9.31"
  sha256 "83abe171ae40ec3c61ba1f95cb1adae1e3781ffa476236177d18f72394d60ae4"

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
