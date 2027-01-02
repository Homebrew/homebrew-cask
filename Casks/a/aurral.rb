cask "aurral" do
  version "3.6.0"
  sha256 "0667bff791e47b2a8082866d5140eaba1a49b3f16af3fbdc363f39aec7ea8083"

  url "https://github.com/lklynet/aurral/releases/download/v#{version}/Aurral-#{version}-mac-arm64.dmg"
  name "Aurral"
  desc "Self-hosted music player that finds and downloads music"
  homepage "https://aurral.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Aurral.app"

  zap trash: [
    "~/Library/Application Support/Aurral",
    "~/Library/Caches/aurral-desktop-updater",
    "~/Library/Caches/org.aurral.desktop",
    "~/Library/Caches/org.aurral.desktop.ShipIt",
    "~/Library/HTTPStorages/org.aurral.desktop",
    "~/Library/Logs/Aurral",
    "~/Library/Preferences/org.aurral.desktop.plist",
    "~/Library/Saved Application State/org.aurral.desktop.savedState",
  ]
end
