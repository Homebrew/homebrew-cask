cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.35.1"
  sha256 arm:   "f4b06714fa5f088785596baa3ae9d685dbfe03687b21bca967eaea9110e7df6d",
         intel: "6b544c9c4a2930f311112829a257782267c72a2fb93ca8561d399d1683e61e07"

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
