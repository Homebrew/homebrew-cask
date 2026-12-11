cask "nod" do
  arch arm: "arm64", intel: "x64"

  version "0.10.14"
  sha256 arm:   "efe399a2ef77a7e8911137c8d2884b4a7f917165d35f3221b42f301871f969e0",
         intel: "88e2c3c7b9ff67f79e1f4847823d454c1afc3c6b61ff0ea6d8c279f755a147a5"

  url "https://github.com/n8n-io/nod/releases/download/nod-v#{version}/nod-#{arch}.dmg"
  name "Nod"
  desc "Personal AI agent"
  homepage "https://nod.n8n.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Nod.app"

  uninstall quit: "dev.nod.desktop"

  zap trash: [
    "~/.nod-desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.nod.desktop.sfl*",
    "~/Library/Application Support/nod",
    "~/Library/Caches/dev.nod.desktop",
    "~/Library/Caches/dev.nod.desktop.ShipIt",
    "~/Library/HTTPStorages/dev.nod.desktop",
    "~/Library/Preferences/dev.nod.desktop.plist",
  ]
end
