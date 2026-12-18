cask "app-cleaner" do
  version "10.0.5,2460"
  sha256 "947880856b59c09485bcad4451d7ee5b431b0e5bc0a92712921971a5788492ca"

  url "https://download.nektony.com/download/app-cleaner-uninstaller/app-cleaner-uninstaller.dmg?build=#{version.csv.second}"
  name "Nektony App Cleaner & Uninstaller"
  desc "Uninstaller and cleaning assistant"
  homepage "https://nektony.com/mac-app-cleaner"

  livecheck do
    url "https://download.nektony.com/pro-support/v3/app-cleaner/update/update.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "App Cleaner #{version.major}.app"

  zap trash: [
    "~/Library/Application Scripts/8DKG4XB37M.group.com.nektony.App-Cleaner-SIII",
    "~/Library/Application Scripts/com.nektony.App-Cleaner-Pro",
    "~/Library/Application Support/com.nektony.App-Cleaner-Pro",
    "~/Library/Application Support/com.nektony.App-Cleaner-SIII",
    "~/Library/Caches/com.nektony.App-Cleaner-Pro",
    "~/Library/Caches/com.nektony.App-Cleaner-SIII",
    "~/Library/Containers/com.nektony.StartupDiskFull",
    "~/Library/Group Containers/8DKG4XB37M.group.com.nektony.App-Cleaner-SIII",
    "~/Library/HTTPStorages/com.nektony.App-Cleaner-SIII",
    "~/Library/Preferences/com.nektony.App-Cleaner-Pro.plist",
    "~/Library/Preferences/com.nektony.App-Cleaner-SIII.plist",
    "~/Library/Saved Application State/com.nektony.App-Cleaner-Pro.savedState",
  ]
end
