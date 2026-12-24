cask "airsync" do
  version "4.3.0"
  sha256 "8a5299dc5d9fb43a154b6c60600989f06b389a39e8d1bac4184c654171c17e31"

  url "https://github.com/sameerasw/airsync-mac/releases/download/v#{version}/AirSync.dmg"
  name "AirSync"
  desc "Continuity tools for use with Android devices"
  homepage "https://github.com/sameerasw/airsync-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "AirSync.app"

  uninstall quit: "sameerasw.airsync-mac"

  zap trash: [
    "~/Library/Application Scripts/sameerasw.airsync-mac.share",
    "~/Library/Application Scripts/sameerasw.airsync-mac.widget",
    "~/Library/Application Support/airsync-mac",
    "~/Library/Caches/sameerasw.airsync-mac",
    "~/Library/Containers/sameerasw.airsync-mac.share",
    "~/Library/Containers/sameerasw.airsync-mac.widget",
    "~/Library/Preferences/sameerasw.airsync-mac.plist",
    "~/Library/Saved Application State/sameerasw.airsync-mac.savedState",
  ]
end
