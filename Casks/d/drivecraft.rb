cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.34.1"
  sha256 arm:   "3edb2679c31e52a96065691858cf66530b9b9dc5dfffb4ea8d6bddd8eee29ee9",
         intel: "0fc2b18e15003f49f80403a4032424caf4b23499ff2d66bde4bd24a060dd9bcc"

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
