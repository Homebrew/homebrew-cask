cask "spaceeye" do
  arch arm: "-arm64"

  version "3.0.2"
  sha256 arm:   "572f917ad31aae8306f767d2011c74eaee2825a3d340579ba1c1708a43d55bec",
         intel: "111806181b41345013616140357210240ff201439cd96cec34428cc28a8c5875"

  url "https://github.com/KYDronePilot/SpaceEye/releases/download/v#{version}/SpaceEye-#{version}#{arch}.dmg"
  name "SpaceEye"
  desc "Live satellite imagery of Earth as desktop wallpaper"
  homepage "https://spaceeye.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "SpaceEye.app"

  uninstall quit: "com.kydronepilot.spaceeye"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.kydronepilot.spaceeye.sfl*",
    "~/Library/Application Support/space-eye",
    "~/Library/Caches/com.kydronepilot.spaceeye",
    "~/Library/Caches/com.kydronepilot.spaceeye.ShipIt",
    "~/Library/Caches/space-eye-updater",
    "~/Library/Logs/space-eye",
    "~/Library/Preferences/com.kydronepilot.spaceeye.plist",
    "~/Library/Saved Application State/com.kydronepilot.spaceeye.savedState",
  ]
end
