cask "geolibre" do
  arch arm: "aarch64", intel: "x64"

  version "3.16.0"
  sha256 arm:   "7d4c96acd5a225f080c23eb42ccf5d63d716f738d39a1aa5add443bd2c6b7d8d",
         intel: "d621c34e76dfb1e1fe9ff44864967770cd33a9e11dc1f5647b541abdec9fd271"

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
