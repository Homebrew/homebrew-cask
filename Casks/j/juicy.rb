cask "juicy" do
  version "1.6.4,2612182159"
  sha256 "9c4fc2bad7f9d2694bf2d5e00d96c863a76e535076a954fab2736781756f093c"

  url "https://cdn.amore.computer/releases/io.sevendegrees.juicy.direct/#{version.csv.first}-#{version.csv.second}/Juicy.dmg"
  name "Juicy"
  desc "Menu bar battery monitor with custom charge alerts and health tracking"
  homepage "https://getjuicy.app/"

  livecheck do
    url "https://releases.getjuicy.app/v1/apps/io.sevendegrees.juicy.direct/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Juicy.app"

  zap trash: [
    "~/Library/Application Scripts/2BCW334S4D.io.sevendegrees.juicy",
    "~/Library/Application Scripts/io.sevendegrees.juicy.direct.JuicyWidgets",
    "~/Library/Application Support/Juicy",
    "~/Library/Caches/io.sevendegrees.juicy.direct",
    "~/Library/Containers/io.sevendegrees.juicy.direct.JuicyWidgets",
    "~/Library/Group Containers/2BCW334S4D.io.sevendegrees.juicy",
    "~/Library/HTTPStorages/io.sevendegrees.juicy.direct",
    "~/Library/Preferences/io.sevendegrees.juicy.direct.plist",
    "~/Library/WebKit/io.sevendegrees.juicy.direct",
  ]
end
