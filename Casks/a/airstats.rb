cask "airstats" do
  version "1.7.1"
  sha256 "505c75071f60674a44c5a5708e2ba00df25b2a62dfbf8ada0eea4e70bb3190de"

  url "https://github.com/byrencheema/airstats/releases/download/v#{version}/AirStats.dmg"
  name "AirStats"
  desc "Menu bar system monitor"
  homepage "https://airstats.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AirStats.app"

  uninstall quit: "com.airstat.AirStats"

  zap trash: [
    "~/Library/Application Support/AirStats",
    "~/Library/Caches/com.airstat.AirStats",
    "~/Library/HTTPStorages/com.airstat.AirStats",
    "~/Library/Preferences/com.airstat.AirStats.plist",
  ]
end
