cask "zalo" do
  version "26.12.21"
  sha256 "011adb6a5ecc6015336c56cb50649a91d75f750f45aab84b8cbbbde5ae1ffa61"

  url "https://res-download-pc.zadn.vn/mac/ZaloSetup-universal-#{version}.dmg"
  name "Zalo"
  desc "Messaging and calling application"
  homepage "https://zalo.me/"

  livecheck do
    url "https://zalo.me/download/zalo-pc"
    strategy :header_match
  end

  depends_on macos: :monterey

  app "Zalo.app"

  uninstall quit: "com.vng.zalo"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.vng.zalo.sfl*",
    "~/Library/Application Support/Zalo",
    "~/Library/Application Support/ZaloData",
    "~/Library/Application Support/ZaloPC",
    "~/Library/Preferences/com.vng.zalo.*.plist",
    "~/Library/Preferences/com.vng.zalo.plist",
    "~/Library/Saved Application State/com.vng.zalo.savedState",
  ]
end
