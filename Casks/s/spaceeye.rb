cask "spaceeye" do
  arch arm: "-arm64"

  version "3.0.0"
  sha256 arm:   "63fc325daddf2d25db456d1ad637dea34b488f81b8d2db903cdea0519f3ae198",
         intel: "d898fd3e48a1c9d2b7bbc47f048a6ac71b74c036f040aa24a3e8ae6001b9650b"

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
