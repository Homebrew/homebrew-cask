cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.31.0"
  sha256 arm:   "bac920a01e48c31709e36d5db3044fbfe8d8232fdb4c664d098286618fde9ddc",
         intel: "533217e54f6e1567d56b49a3bbc0a2efa8ea06884e3070997e29542efef0afae"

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
