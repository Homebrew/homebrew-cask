cask "cleanmymac" do
  version "5.8.0,50800.0.2612221313"
  sha256 "30917b692e2c8e9e53b3853262254c61a2590acc22420b0dba3ccc7721e0e54d"

  url "https://updates.cleanmymac.com/com.macpaw.cleanmymac#{version.major}/releases/CleanMyMac#{version.major}_#{version.csv.second}.zip"
  name "CleanMyMac"
  desc "Tool to remove unnecessary files and folders from disk"
  homepage "https://macpaw.com/cleanmymac"

  livecheck do
    url "https://updates.cleanmymac.com/com.macpaw.cleanmymac#{version.major}/updates.xml"
    strategy :sparkle do |item|
      "#{item.short_version},#{item.version}"
    end
  end

  auto_updates true
  conflicts_with cask: "cleanmymac-zh"
  depends_on :macos

  # Renamed for consistency: app name is different in the Finder and in a shell.
  app "CleanMyMac_#{version.major}.app", target: "CleanMyMac.app"

  uninstall launchctl:  [
              "com.macpaw.CleanMyMac#{version.major}.HealthMonitor",
              "com.macpaw.CleanMyMac#{version.major}.Menu",
            ],
            quit:       [
              "com.macpaw.CleanMyMac#{version.major}",
              "com.macpaw.CleanMyMac#{version.major}.HealthMonitor",
              "com.macpaw.CleanMyMac#{version.major}.Menu",
            ],
            login_item: "CleanMyMac #{version.major} Menu",
            delete:     "/Library/PrivilegedHelperTools/com.macpaw.CleanMyMac#{version.major}.Agent"

  zap trash: [
    "/Library/LaunchDaemons/com.macpaw.CleanMyMac#{version.major}.Agent.plist",
    "/Library/PrivilegedHelperTools/com.macpaw.CleanMyMac#{version.major}.Agent",
    "/Users/Shared/CleanMyMac_#{version.major}",
    "~/Library/Application Scripts/*.com.macpaw.CleanMyMac*[0-9]",
    "~/Library/Application Scripts/com.macpaw.CleanMyMac#{version.major}.AppIntentsExtension",
    "~/Library/Application Scripts/com.macpaw.CleanMyMac#{version.major}.FinderSyncExtension",
    "~/Library/Application Support/CleanMyMac_#{version.major}",
    "~/Library/Caches/com.macpaw.CleanMyMac#{version.major}*",
    "~/Library/Caches/SentryCrash/CleanMyMac_#{version.major}",
    "~/Library/Containers/com.macpaw.CleanMyMac#{version.major}.AppIntentsExtension",
    "~/Library/Containers/com.macpaw.CleanMyMac#{version.major}.FinderSyncExtension",
    "~/Library/Group Containers/*.com.macpaw.CleanMyMac*[0-9]",
    "~/Library/HTTPStorages/com.macpaw.CleanMyMac#{version.major}*",
    "~/Library/LaunchAgents/com.macpaw.CleanMyMac#{version.major}.Updater.plist",
    "~/Library/Logs/com.macpaw.CleanMyMac#{version.major}",
    "~/Library/Preferences/com.macpaw.CleanMyMac#{version.major}.plist",
    "~/Library/Saved Application State/com.macpaw.CleanMyMac#{version.major}.savedState",
  ]
end
