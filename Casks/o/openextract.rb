cask "openextract" do
  version "0.25.0"
  sha256 "b50347ba312480bf406505a35f84673d0210152c2c3645129b140ff28529e97c"

  url "https://github.com/charleswest775/openextract/releases/download/v#{version}/OpenExtract-#{version}-arm64.dmg"
  name "OpenExtract"
  desc "Extract messages, photos and other data from iPhone backups"
  homepage "https://openextract.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "OpenExtract.app"

  zap trash: [
    "~/Library/Application Support/openextract",
    "~/Library/Caches/com.openextract.app",
    "~/Library/Caches/com.openextract.app.ShipIt",
    "~/Library/Caches/openextract-updater",
    "~/Library/HTTPStorages/com.openextract.app",
    "~/Library/Preferences/com.openextract.app.plist",
  ]
end
