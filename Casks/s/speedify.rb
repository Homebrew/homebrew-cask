cask "speedify" do
  version "17.4.0,4129"
  sha256 "7087e137a7e14587b482cb504dab019fb73a12854f2294939b7b2334ac0ee5d3"

  url "https://downloads.speedify.com/Speedify-#{version.csv.first}.#{version.csv.second}.dmg"
  name "Speedify"
  desc "VPN client"
  homepage "https://speedify.com/"

  livecheck do
    url "https://downloads.speedify.com/SpeedifyInstaller.dmg"
    strategy :extract_plist
  end

  depends_on macos: :monterey

  app "Speedify.app"

  uninstall launchctl: [
    "me.connectify.SMJobBlessHelper",
    "SpeedifyService",
    "SwitchboardService",
  ]

  zap trash: [
    "~/Library/Application Scripts/42L9495X72.speedify",
    "~/Library/Application Scripts/com.connectify.Speedify",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.connectify.speedify.sfl*",
    "~/Library/Containers/com.connectify.Speedify",
    "~/Library/Group Containers/42L9495X72.speedify",
    "~/Library/Speedify",
  ]
end
