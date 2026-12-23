cask "wowup" do
  arch arm: "-arm64"

  version "2.26.0"
  sha256 arm:   "0ad632f5c8810bc2ee5477769103a409c787a7a035470ae9629a9b21a2c8d176",
         intel: "55c15b8c0313c22d8af2583e851092b79012425516d1a88a4d0af3f03fdd5155"

  url "https://github.com/WowUp/WowUp/releases/download/v#{version}/WowUp-#{version}#{arch}.dmg"
  name "WowUp"
  desc "World of Warcraft addon manager"
  homepage "https://wowup.io/"

  auto_updates true
  depends_on macos: :monterey

  app "WowUp.app"

  uninstall quit: "io.wowup.jliddev"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.wowup.jliddev.sfl*",
    "~/Library/Application Support/WowUp",
    "~/Library/Logs/WowUp",
    "~/Library/Preferences/io.wowup.jliddev.plist",
    "~/Library/Saved Application State/io.wowup.jliddev.savedState",
  ]
end
