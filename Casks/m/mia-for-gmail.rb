cask "mia-for-gmail" do
  version "3.0.1"
  sha256 "ea5e52558096c6c0b4fe2efeb629297baf726a3e5301552d28b67ad44950860f"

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
