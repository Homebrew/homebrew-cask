cask "snowhush" do
  version "0.15.0"
  sha256 "5bbdfd43fa1ac75d52091922b0e4616f86f67cc125859485c7eb6419a48a1062"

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
