cask "drivecraft" do
  arch arm: "arm64", intel: "x64"

  version "0.37.0"
  sha256 arm:   "0090892ed28a132e1c8898bfee1e26d23ae4a254ac3bd0c7c5ff7be3485867a7",
         intel: "b64ac9db41d6b3b57f5af8966048f66383e3f5b03fd8802fd2ffb923db8969dd"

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
