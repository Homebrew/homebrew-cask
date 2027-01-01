cask "tactile" do
  version "1.2.1"
  sha256 "9d083ae7e4da69ada4f5115adbed5806ace266bbc6ce6ccf5658b9a2860d1b27"

  url "https://github.com/Mason363/Tactile/releases/download/v#{version}/Tactile-#{version}.zip"
  name "Tactile"
  desc "System-wide haptic feedback for Force Touch trackpads"
  homepage "https://tactile.masn.studio/"

  livecheck do
    url "https://raw.githubusercontent.com/Mason363/Tactile/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tactile.app"

  zap trash: [
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/com.masonchen.tactile.bridge.json",
    "~/Library/Application Support/Tactile",
    "~/Library/Caches/com.masonchen.Tactile",
    "~/Library/HTTPStorages/com.masonchen.Tactile",
    "~/Library/Preferences/com.masonchen.Tactile.plist",
  ]
end
