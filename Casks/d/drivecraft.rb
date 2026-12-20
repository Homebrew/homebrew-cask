cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.29.0"
  sha256 arm:   "a9c768ad16ea01299f9d94e0cb167835b27b9350e0fd7b56a43eaaa648b9b769",
         intel: "c08a11929c3f473c3c857b955aad49b07d51ada294b4f1f9ab08ca7634298beb"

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
