cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.27.0"
  sha256 arm:   "8fd7bb89d65ac37112a9d01f09bd9724e28a0ff17fccc34374fa7aad4b52fcf1",
         intel: "f42924e32262f6f174467a154ca6db66e05da1e51831bada23bf0e32ff674ce6"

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
            delete:    "~/Library/LaunchAgents/io.github.fballiano.drivecraft.plist"

  zap trash: [
    "~/Library/Application Support/drivecraft",
    "~/Library/Application Support/io.github.fballiano.drivecraft",
    "~/Library/Preferences/io.github.fballiano.drivecraft.plist",
  ]
end
