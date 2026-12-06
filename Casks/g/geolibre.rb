cask "geolibre" do
  arch arm: "aarch64", intel: "x64"

  version "3.12.0"
  sha256 arm:   "93f9b395ae9581ba1d3a8483fe8d53b5169aae854be43d1f5ec8e158ca4bc1c9",
         intel: "1e0043cf78086debffea03e928d5246a3fb59b2cec54f457efe04a2161d44827"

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
