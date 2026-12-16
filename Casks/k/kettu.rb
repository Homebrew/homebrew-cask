cask "kettu" do
  arch arm: "arm64", intel: "x64"

  version "0.1.77"
  sha256 arm:   "8d057658ad2e393a0a64968a2a4cff45c508481a4f7562484c97feaca8ce21a3",
         intel: "ee0381cdb78d662a60734760158ebbb6e3baf8f368c53cbf57bb741f95a55844"

  url "https://github.com/KettuAI/Kettu/releases/download/v#{version}/Kettu-#{version}-#{arch}.dmg"
  name "Kettu"
  desc "Workspace for running multiple coding agents side by side"
  homepage "https://www.kettu.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Kettu.app"

  zap trash: [
    "~/.kettu",
    "~/Library/Application Support/Kettu",
    "~/Library/Caches/kettu-updater",
    "~/Library/Caches/sh.kettu.app",
    "~/Library/Caches/sh.kettu.app.ShipIt",
    "~/Library/HTTPStorages/sh.kettu.app",
    "~/Library/Logs/Kettu",
    "~/Library/Preferences/sh.kettu.app.plist",
  ]
end
