cask "onecast" do
  version "3.6"
  sha256 "c6697c8c41df4bc7d83207403a50daaeaff2b0a277fa4f4bb6cdb4c7e6038645"

  url "https://onecast.me/updates/release/OneCast-#{version}.dmg"
  name "OneCast"
  desc "Xbox remote play"
  homepage "https://www.onecast.me/"

  livecheck do
    url "https://www.onecast.me/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "OneCast.app"

  zap trash: [
    "~/Library/Application Support/com.onecast.macos",
    "~/Library/Application Support/OneCast",
    "~/Library/Caches/com.onecast.macos",
    "~/Library/HTTPStorages/com.onecast.macos",
    "~/Library/Preferences/com.onecast.macos.plist",
    "~/Library/WebKit/com.onecast.macos",
  ]
end
