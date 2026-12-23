cask "tally-arbiter" do
  arch arm: "arm64", intel: "x64"

  version "3.5.0"
  sha256 arm:   "6f3bf65d1eabf9722e758ff9eaa72f59bd694ae20bb6fccc0d5cc5090226f587",
         intel: "85aaf3438b3f67d3ad023f6dc09d7eb6003d08bf9ec888ec7a5170462e8cce74"

  url "https://github.com/josephdadams/TallyArbiter/releases/download/v#{version}/tallyarbiter-v#{version}-mac-#{arch}.dmg"
  name "TallyArbiter"
  desc "Camera tally light system"
  homepage "https://www.tallyarbiter.com/"

  depends_on macos: :monterey

  app "Tally Arbiter.app"

  # The app cancels any quit request that doesn't come from its tray menu
  uninstall signal: [
    ["TERM", "dev.josephadams.tallyarbiter"],
    ["KILL", "dev.josephadams.tallyarbiter"],
  ]

  zap trash: [
    "~/Library/Application Support/tallyarbiter",
    "~/Library/Preferences/com.electron.tallyarbiter.plist",
    "~/Library/Preferences/dev.josephadams.tallyarbiter.plist",
    "~/Library/Preferences/TallyArbiter",
  ]
end
