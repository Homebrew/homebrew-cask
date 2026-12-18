cask "mia-for-gmail" do
  version "3.0.3"
  sha256 "6e84348f4e6141f84c768e2a999e2579c511537b918c87c97ac4979de4f052c0"

  url "https://www.sovapps.com/application/notifier-pro-for-gmail/mia.#{version}.zip"
  name "Mia for Gmail"
  desc "Desktop email client for Gmail"
  homepage "https://www.miaforgmail.com/"

  livecheck do
    url "https://www.sovapps.com/application/notifier-pro-for-gmail/notifier.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "Mia for Gmail.app"

  uninstall quit: "com.sovapps.gmailnotifier"

  zap trash: [
    "~/Library/Application Scripts/com.sovapps.*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.sovapps.gmailnotifier.sfl*",
    "~/Library/Caches/com.sovapps.gmailnotifier",
    "~/Library/Containers/com.sovapps.launchAtLoginHelper",
    "~/Library/HTTPStorages/com.sovapps.gmailnotifier",
    "~/Library/Preferences/com.sovapps.gmailnotifier.plist",
  ]
end
