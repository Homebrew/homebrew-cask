cask "enviouswispr" do
  version "2.6.3"
  sha256 "fc8f6b04f4639a4eb4be29c055ee0a655a8488be086461c57a86109679072787"

  url "https://github.com/saurabhav88/EnviousWispr/releases/download/v#{version}/EnviousWispr-#{version}.dmg"
  name "EnviousWispr"
  desc "On-device voice dictation and meeting notes"
  homepage "https://enviouswispr.com/"

  livecheck do
    url "https://enviouswispr.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "EnviousWispr.app"

  uninstall quit: "com.enviouswispr.app"

  zap trash: [
    "~/Library/Application Scripts/9UT54V24XG.com.enviouswispr.mac-share",
    "~/Library/Application Scripts/com.enviouswispr.app.share",
    "~/Library/Application Support/com.enviouswispr.app",
    "~/Library/Application Support/EnviousWispr",
    "~/Library/Caches/com.enviouswispr.app",
    "~/Library/Caches/EnviousWispr",
    "~/Library/Containers/com.enviouswispr.app.share",
    "~/Library/Group Containers/9UT54V24XG.com.enviouswispr.mac-share",
    "~/Library/HTTPStorages/com.enviouswispr.app",
    "~/Library/HTTPStorages/com.enviouswispr.app.binarycookies",
    "~/Library/HTTPStorages/EnviousWispr",
    "~/Library/Logs/EnviousWispr",
    "~/Library/Preferences/com.enviouswispr.app.plist",
  ]
end
