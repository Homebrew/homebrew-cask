cask "kettu" do
  arch arm: "arm64", intel: "x64"

  version "0.1.80"
  sha256 arm:   "1d34dd3760fef674a5e46fa6268b77cfcd5f2383b505741db289f424d5d5c674",
         intel: "55deffb04c52ef53a5b0e4afc6a97143c645089b9f337e0983a250b25dc4a1f0"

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
