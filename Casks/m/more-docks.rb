cask "more-docks" do
  version "1.3.7,215"
  sha256 "6832e18ae7c53ea3a89e97f69bf2da9abfde2afac8f3cc98582ee7c5fad08529"

  url "https://moredocks.kitpear.com/download/MoreDocks-#{version.csv.first}-#{version.csv.second}-arm64.zip"
  name "More Docks"
  desc "Real Dock on every display"
  homepage "https://moredocks.kitpear.com/"

  livecheck do
    url :homepage
    regex(/MoreDocks[._-]v?(\d+(?:\.\d+)+)[._-](\d+)[._-]arm64\.zip/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "More Docks.app"

  zap trash: [
    "~/Library/Application Support/MoreDocks",
    "~/Library/Caches/app.moredocks.mac",
    "~/Library/HTTPStorages/app.moredocks.mac",
    "~/Library/HTTPStorages/app.moredocks.mac.binarycookies",
    "~/Library/Preferences/app.moredocks.mac.plist",
  ]
end
