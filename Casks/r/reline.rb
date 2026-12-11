cask "reline" do
  arch arm: "arm64", intel: "x64"

  version "0.7.3"
  sha256 arm:   "a73a275900b7d573ccfe91146f287538caccf1845de3b321f2c14fc4b0e2b58d",
         intel: "d1554531e303f1cfbca1a60e2aa71c7eb9685e9e904c108de882ac41589dddea"

  url "https://cdn.reline.so/releases/#{version}/Reline-#{version}-#{arch}.dmg"
  name "Reline"
  desc "Meeting recorder and notepad"
  homepage "https://www.reline.so/"

  livecheck do
    url "https://cdn.reline.so/releases/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Reline.app"

  uninstall quit: "studio.reline.desktop"

  zap trash: [
    "~/Library/Application Support/@reline",
    "~/Library/Caches/@relinedesktop-updater",
    "~/Library/Caches/studio.reline.desktop",
    "~/Library/Caches/studio.reline.desktop.ShipIt",
    "~/Library/HTTPStorages/studio.reline.desktop",
    "~/Library/Preferences/studio.reline.desktop.plist",
  ]
end
