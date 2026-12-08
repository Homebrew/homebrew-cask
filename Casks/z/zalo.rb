cask "zalo" do
  version "26.12.10"
  sha256 "6ab12a334cbfd57830aad367343e4f066bfa0c35bebd20f0f853e7c54bb07112"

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
