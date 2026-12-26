cask "geospoof-gps" do
  version "0.2.3"
  sha256 "9d4ce24717cd08436aa9812a7bec558a2e48291d8a288b79d42fad9683e99660"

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
