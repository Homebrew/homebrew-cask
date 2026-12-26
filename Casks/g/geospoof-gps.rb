cask "geospoof-gps" do
  version "0.2.4"
  sha256 "0141eeb54f8997125c9b98eda938f94d7517b78d5cdd7077195d05624638bd1d"

  url "https://cdn.geospoof.com/gps/GeoSpoof-GPS-v#{version}.dmg"
  name "GeoSpoof GPS"
  desc "Menu bar app that sets the GPS location of a connected iPhone"
  homepage "https://geospoof.com/gps"

  livecheck do
    url "https://cdn.geospoof.com/gps/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "GeoSpoof GPS.app"

  uninstall quit:       "com.moonloaf.geospoof.gps",
            login_item: "GeoSpoof GPS"

  zap trash: [
    "~/Library/Application Support/GeoSpoof GPS",
    "~/Library/Caches/com.moonloaf.geospoof.gps",
    "~/Library/HTTPStorages/com.moonloaf.geospoof.gps",
    "~/Library/Logs/GeoSpoof GPS",
    "~/Library/Preferences/com.moonloaf.geospoof.gps.plist",
    "~/Library/WebKit/com.moonloaf.geospoof.gps",
  ]
end
