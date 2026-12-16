cask "kettu" do
  arch arm: "arm64", intel: "x64"

  version "0.1.78"
  sha256 arm:   "c191ed28a257bc74111edcd2464cc92aa226f3dc543de3c9ae37297e951d9791",
         intel: "132cfdc43a9ecad144cc6b877e46eb07e975f15d06a867710c9f0d74a13869b4"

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
