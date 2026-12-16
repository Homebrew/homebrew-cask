cask "tiger-trade" do
  version "9.31.3"
  sha256 "3036141aa25ae10e31d6ea2ed04f7e7cb0d7b6aa8204e606b7994b02de146cbe"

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
