cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.33.0"
  sha256 arm:   "021ebe93951faebe3735c553620b959dd3c8d93d0afa9c3e4cbe2dc111004df5",
         intel: "7271d55a294fcd286c77371e9024ff00079dc58014d1e0f04c9c692aafe4c8d6"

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
