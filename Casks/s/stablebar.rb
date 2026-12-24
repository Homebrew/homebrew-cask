cask "stablebar" do
  version "0.25.0"
  sha256 "0f00e4dbb637735ea21e917405f5352d2b62e239a8583c2fb95919e902be87a9"

  url "https://github.com/stablebox/StableBar/releases/download/v#{version}/StableBar.dmg"
  name "StableBar"
  desc "Configurable menu bar"
  homepage "https://stablebar.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "StableBar.app"

  uninstall quit: "org.stablebar.app"

  zap trash: [
    "~/Library/Application Support/StableBar",
    "~/Library/Caches/org.stablebar.app",
    "~/Library/Caches/org.stablebar.app.sparkle",
    "~/Library/Caches/StableBar",
    "~/Library/HTTPStorages/org.stablebar.app",
    "~/Library/HTTPStorages/org.stablebar.app.binarycookies",
    "~/Library/Preferences/org.stablebar.app.plist",
  ]
end
