cask "geolibre" do
  arch arm: "aarch64", intel: "x64"

  version "3.13.0"
  sha256 arm:   "76c9ec78de42d41b5b28c318b37d928cebff3ea5b29ef294afd904adfff95e0e",
         intel: "7abe762576b81ce8612c490eeb35c2164bcdfd3d7e12801813e7250504e539bb"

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
