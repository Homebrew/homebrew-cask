cask "geolibre" do
  arch arm: "aarch64", intel: "x64"

  version "3.14.0"
  sha256 arm:   "8e3a353e88d4e50b44c774374fa6040dd6432395b22bf2f8612ea4c99f4707e0",
         intel: "c9dc19cc8305073707e8048a3a58cf35dfa25ae8b59a4519fa64ef5755c06ed4"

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
