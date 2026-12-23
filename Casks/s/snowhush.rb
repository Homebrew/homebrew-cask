cask "snowhush" do
  version "0.16.0"
  sha256 "f590020d88489a1102143a02e2a8a94469ad8724baea391def0ac985b79ae65d"

  url "https://github.com/mbezruchko/Snowhush/releases/download/v#{version}/Snowhush.dmg"
  name "Snowhush"
  desc "Animated weather effects on the desktop"
  homepage "https://snowhush.app/"

  livecheck do
    url "https://github.com/mbezruchko/Snowhush/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Snowhush.app"

  uninstall quit: "com.mbezruchko.Snowhush"

  zap trash: [
    "~/Library/Caches/com.mbezruchko.Snowhush",
    "~/Library/HTTPStorages/com.mbezruchko.Snowhush",
    "~/Library/HTTPStorages/com.mbezruchko.Snowhush.binarycookies",
    "~/Library/Preferences/com.mbezruchko.Snowhush.plist",
    "~/Library/WebKit/com.mbezruchko.Snowhush",
  ]
end
