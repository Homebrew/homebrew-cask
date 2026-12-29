cask "tiger-trade" do
  version "9.32.2"
  sha256 "d47e30eed7433510779c1176300256c44a98bdeea99f83f2e20a5d87e22c5f18"

  url "https://download.tigerfintech.com/desktop/cdn/f/TigerTrade_#{version}.dmg"
  name "Tiger Trade"
  name "老虎证券"
  desc "Trading platform"
  homepage "https://www.itiger.com/sg/download/"

  livecheck do
    url "https://download.tigerfintech.com/desktop/cdn/f/TigerTrade_latest.dmg"
    strategy :extract_plist do |items|
      items["com.itiger.TigerTrade-Mac"]&.short_version
    end
  end

  depends_on :macos

  app "Tiger Trade.app"

  zap trash: [
    "~/Library/Application Scripts/com.itiger.TigerTrade-Mac",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.itiger.tigertrade-mac.sfl*",
    "~/Library/Containers/com.itiger.TigerTrade-Mac",
  ]
end
