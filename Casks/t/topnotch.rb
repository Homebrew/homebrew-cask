cask "topnotch" do
  version "1.4"
  sha256 "593333b790adf01f45fd514d9a699ba5bac68766748be1722abe758159553dcf"

  url "https://updates.topnotch.app/TopNotch-#{version}.dmg"
  name "TopNotch"
  desc "Utility to hide the notch"
  homepage "https://topnotch.app/"

  livecheck do
    url "https://updates.topnotch.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "TopNotch.app"

  uninstall quit:   "pl.maketheweb.TopNotch",
            signal: ["TERM", "pl.maketheweb.TopNotch"]

  zap trash: [
    "~/Library/Application Scripts/pl.maketheweb.TopNotch-LaunchAtLoginHelper",
    "~/Library/Application Support/TopNotch",
    "~/Library/Caches/pl.maketheweb.TopNotch",
    "~/Library/Containers/pl.maketheweb.TopNotch-LaunchAtLoginHelper",
    "~/Library/HTTPStorages/pl.maketheweb.TopNotch",
    "~/Library/Preferences/pl.maketheweb.TopNotch.plist",
    "~/Library/WebKit/pl.maketheweb.TopNotch",
  ]
end
