cask "kmeet" do
  version "2.1.1"
  sha256 "26ee71dbec64d46ae54bb74fa4929c29144b8b25e218d7804b177adf6932441b"

  url "https://download.storage5.infomaniak.com/meet/kmeet-desktop-#{version}-mac.dmg"
  name "kMeet"
  desc "Client for the kMeet videoconferencing solution"
  homepage "https://kmeet.infomaniak.com/"

  livecheck do
    url "https://download.storage5.infomaniak.com/meet/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "kMeet.app"

  uninstall launchctl: "com.infomaniak.meet.ShipIt",
            quit:      "com.infomaniak.meet"

  zap trash: [
    "~/Library/Application Support/Caches/kmeet-electron-updater",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.infomaniak.meet.sfl*",
    "~/Library/Application Support/kMeet",
    "~/Library/Caches/com.infomaniak.meet*",
    "~/Library/HTTPStorages/com.infomaniak.meet",
    "~/Library/Logs/kMeet",
    "~/Library/Preferences/com.infomaniak.meet.plist",
  ]
end
