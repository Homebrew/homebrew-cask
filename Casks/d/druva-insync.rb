cask "druva-insync" do
  version "8.2.1,111006"
  sha256 "2ef80d94ab158a097d9d8c3eeb02b7cfc7a17dfa68ced3109d4ea6a06bc5200f"

  url "https://downloads.druva.com/downloads/inSync/MAC/#{version.csv.first}/inSync-#{version.csv.first}-r#{version.csv.second}.dmg"
  name "Druva inSync"
  desc "Endpoint backup client"
  homepage "https://www.druva.com/"

  livecheck do
    url "https://downloads.druva.com/insync/js/data.json"
    regex(%r{/MAC/(\d+(?:\.\d+)+)/inSync[._-]v?\1-r(\d+)\.dmg}i)
    strategy :json do |json, regex|
      # The feed lists GovCloud builds in a second macOS entry.
      macos = json.find { |platform| platform["title"] == "macOS" && platform["cloudopsNotes"]&.exclude?("GOV") }
      macos&.dig("installerDetails")&.map do |item|
        match = item["downloadURL"]&.match(regex)
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  depends_on macos: :sonoma

  pkg "Install inSync.pkg"

  uninstall launchctl: [
              "com.druva.inSyncAgent",
              "com.druva.inSyncDecom",
              "com.druva.inSyncUpgrade",
              "com.druva.inSyncUpgradeDaemon",
            ],
            quit:      "com.druva.inSyncClient",
            pkgutil:   "com.druva.inSync.pkg",
            delete:    [
              "/Library/LaunchAgents/inSyncAgent.plist",
              "/Library/LaunchAgents/inSyncUpgrade.plist",
              "/Library/LaunchDaemons/inSyncDecommission.plist",
              "/Library/LaunchDaemons/inSyncUpgradeDaemon.plist",
            ]

  zap delete: [
        "/Library/Application Support/inSync",
        "/Library/Application Support/inSyncClient",
        "/private/var/log/inSync",
      ],
      trash:  [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.druva.insyncclient.sfl*",
        "~/Library/Application Support/inSync",
        "~/Library/Application Support/inSyncClient",
        "~/Library/Containers/com.druva.inSync.FinderPlugin",
        "~/Library/Group Containers/com.druva.inSync.sharedDefaults",
        "~/Library/Preferences/com.druva.inSync.plist",
        "~/Library/Preferences/com.druva.inSyncClient.plist",
      ]
end
