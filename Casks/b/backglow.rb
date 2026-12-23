cask "backglow" do
  version "1.3.1"
  sha256 "98f766928ffe3633d68b1cc0e9a7d13c46c81bda16db78587f5cdfc3fddb09dd"

  url "https://backglow.app/Backglow-#{version}.dmg"
  name "Backglow"
  desc "Menu bar app to control the glowing logo on the MacBook Pro"
  homepage "https://backglow.app/"

  livecheck do
    url "https://backglow.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Backglow.app"

  uninstall quit: "co.supershort.backglow"

  zap trash: [
    "~/Library/Application Scripts/co.supershort.backglow.control",
    "~/Library/Caches/co.supershort.backglow",
    "~/Library/Containers/co.supershort.backglow.control",
    "~/Library/HTTPStorages/co.supershort.backglow",
    "~/Library/Preferences/co.supershort.backglow.plist",
  ]
end
