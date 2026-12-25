cask "snowhush" do
  version "0.17.0"
  sha256 "f205748be8f75f6065c69ca534dd489ec06308c562c7565ff91e8102322f675d"

  url "https://github.com/mbezruchko/Snowhush/releases/download/v#{version}/Snowhush.dmg"
  name "Snowhush"
  desc "Animated weather effects on the desktop"
  homepage "https://snowhush.app/"

  livecheck do
    url "https://github.com/mbezruchko/Snowhush/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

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
