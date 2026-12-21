cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.30.0"
  sha256 arm:   "e65712069cda6af5bfa5a821628658acce69dc7880183705d264a47bc1f4e2bd",
         intel: "bb33322f2eeaaf0cab1da2ac9611a6f2e2ea27faaad20f4e4715cd940e9bc2f5"

  url "https://github.com/fballiano/drivecraft/releases/download/v#{version}/DriveCraft-#{version}-macos-#{arch}.zip"
  name "DriveCraft"
  desc "Sync client for OneDrive, Dropbox, Box and other cloud storage services"
  homepage "https://drivecraft.fabrizioballiano.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "DriveCraft.app"

  uninstall launchctl: "io.github.fballiano.drivecraft",
            quit:      "io.github.fballiano.drivecraft"

  zap trash: [
    "~/Library/Application Support/drivecraft",
    "~/Library/Application Support/io.github.fballiano.drivecraft",
    "~/Library/Preferences/io.github.fballiano.drivecraft.plist",
  ]
end
