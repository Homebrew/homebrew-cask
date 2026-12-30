cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.35.2"
  sha256 arm:   "d79e3c8959a3a1149df74add9089c844d4fbc87fc06d041ebcb7262b5e50831d",
         intel: "d6feb368546c0e398aa5a18a296d9112fcd3a3b1d0bc9243bb54517cadbc4ad6"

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
