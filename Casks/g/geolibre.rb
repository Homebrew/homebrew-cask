cask "geolibre" do
  arch arm: "aarch64", intel: "x64"

  version "3.15.0"
  sha256 arm:   "d2b65df947a84de813e135b756acf22ad677cbed96e78976eb2fe477cf864450",
         intel: "d4bba3dc3c979671e6f3bad3d4abf5dfd175edfb2d865a9d8311601b2b398e18"

  url "https://github.com/opengeos/GeoLibre/releases/download/v#{version}/GeoLibre.Desktop_#{version}_#{arch}.dmg"
  name "GeoLibre Desktop"
  desc "GIS platform"
  homepage "https://geolibre.app/"

  depends_on :macos

  app "GeoLibre Desktop.app"

  zap trash: [
    "~/Library/Application Support/org.geolibre.desktop",
    "~/Library/Caches/org.geolibre.desktop",
    "~/Library/Preferences/org.geolibre.desktop.plist",
    "~/Library/Saved Application State/org.geolibre.desktop.savedState",
    "~/Library/WebKit/org.geolibre.desktop",
  ]
end
