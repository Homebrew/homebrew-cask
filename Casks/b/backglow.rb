cask "backglow" do
  version "1.2.2"
  sha256 "16e4615cab001f022e1d7345602c861314770db8d08ff5dc794ddfb5c17599f6"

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
