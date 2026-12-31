cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.36.0"
  sha256 arm:   "be657fdc93ef976ae11263d173b8193fa64105c58a038cd4edee7b963e0ca59f",
         intel: "d8e903dfddaa96917579bc84bf742dbb0462741b31dea4edad9c15b8d530aab0"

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
