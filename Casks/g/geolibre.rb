cask "geolibre" do
  arch arm: "aarch64", intel: "x64"

  version "3.17.0"
  sha256 arm:   "7791a4d2955e50f4f3ca019fbe054babaf357dd04709e329cc8d387ff6a7cc05",
         intel: "1bd85141817c2186e62ace0804d27a8fecc3f3d4d623c37462aca3dffcc49523"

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
