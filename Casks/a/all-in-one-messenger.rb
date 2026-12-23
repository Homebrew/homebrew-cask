cask "all-in-one-messenger" do
  version "3.0.0"
  sha256 "d4cb743bed48cbce9bf5e0aed0e9a8b234255342f77f6a8658394df8f6d245c5"

  url "https://all-in-one-messenger.ams3.digitaloceanspaces.com/All-in-One%20Messenger-#{version}-universal.dmg"
  name "All-in-One Messenger"
  desc "Combined interface for various messaging platforms"
  homepage "https://allinone.im/"

  livecheck do
    url "https://all-in-one-messenger.ams3.digitaloceanspaces.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "All-in-One Messenger.app"

  zap trash: [
    "/var/db/receipts/im.allinone.messenger.bom",
    "/var/db/receipts/im.allinone.messenger.plist",
    "~/Library/Application Scripts/im.allinone.messenger",
    "~/Library/Application Support/All-in-One Messenger",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/im.allinone.messenger.sfl*",
    "~/Library/Containers/im.allinone.messenger",
    "~/Library/Preferences/im.allinone.messenger.plist",
    "~/Library/Saved Application State/im.allinone.messenger.savedState",
  ]
end
