cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.32.0"
  sha256 arm:   "5267a0f766fcd59dc906be05bf75a94472c51d805923bbcd4e78975fa8039e45",
         intel: "c22aa29f19fca89347f2a4b95d794ec1ef7504add47fc3ef629604cbfa145a29"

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
