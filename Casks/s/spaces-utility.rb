cask "spaces-utility" do
  version "0.3.44,57"
  sha256 "0e99ef3c0d14325a6ef968373793afde537013516997e9d9179a995478edf553"

  url "https://downloads.getcodeless.top/releases/Spaces-Utility-#{version.csv.first}-b#{version.csv.second}-arm64-macos27.2.dmg"
  name "Spaces Utility"
  desc "Menu bar app to name desktops and find windows across displays"
  homepage "https://www.getcodeless.tech/en/products/spaces-utility"

  livecheck do
    url "https://downloads.getcodeless.top/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Spaces Utility.app"

  zap trash: [
    "~/Library/Caches/local.tomavila.SpacesUtility",
    "~/Library/HTTPStorages/local.tomavila.SpacesUtility",
    "~/Library/Logs/SpacesUtility",
    "~/Library/Preferences/local.tomavila.SpacesUtility.plist",
    "~/Library/WebKit/local.tomavila.SpacesUtility",
  ]
end
