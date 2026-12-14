cask "onecast" do
  version "3.6.1"
  sha256 "038a7a63116518ecb5662e940b3dce395dde25d05548dd17d9d5616ee2026efd"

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
