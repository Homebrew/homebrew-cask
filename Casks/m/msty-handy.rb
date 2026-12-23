cask "msty-handy" do
  version "1.1.1,307"
  sha256 "067a02d6225ea1ae753b784f8af848b3e7b7eddb9d1e8ccbcaf2765336b48a04"

  url "https://handy-assets.msty.ai/app/releases/#{version.csv.first}-#{version.csv.second}/MstyHandy-#{version.csv.first}.dmg"
  name "Msty Handy"
  desc "Collection of offline utilities"
  homepage "https://handy.msty.ai/"

  livecheck do
    url "https://handy-assets.msty.ai/app/latest/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Msty Handy.app"

  uninstall quit: "ai.msty.handy"

  zap trash: [
    "~/Library/Application Scripts/ai.msty.handy.quickaction",
    "~/Library/Application Scripts/ai.msty.handy.share",
    "~/Library/Application Scripts/ai.msty.handy.widgets",
    "~/Library/Application Scripts/S6CF5A8MX9.ai.msty.handy",
    "~/Library/Application Support/MstyHandy",
    "~/Library/Caches/ai.msty.handy",
    "~/Library/Containers/ai.msty.handy.quickaction",
    "~/Library/Containers/ai.msty.handy.share",
    "~/Library/Containers/ai.msty.handy.widgets",
    "~/Library/Group Containers/S6CF5A8MX9.ai.msty.handy",
    "~/Library/HTTPStorages/ai.msty.handy",
    "~/Library/Preferences/ai.msty.handy.plist",
    "~/Library/Saved Application State/ai.msty.handy.savedState",
    "~/Library/WebKit/ai.msty.handy",
  ]
end
