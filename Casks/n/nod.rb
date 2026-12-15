cask "nod" do
  arch arm: "arm64", intel: "x64"

  version "0.10.17"
  sha256 arm:   "29cb90266a7857410e17d7e03dacda2b1ac60d6751a30dd2c74cadfe2fcd5290",
         intel: "f8240c2015a590843898745e95b548e1db0787278f073643108dbd875d8ed6f5"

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
