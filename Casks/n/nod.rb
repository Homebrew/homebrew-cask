cask "nod" do
  arch arm: "arm64", intel: "x64"

  version "0.10.15"
  sha256 arm:   "fe7fb7bc667f18defaa3474aa548a4eefdae863a79f7aac0451fd3348eb0713c",
         intel: "dbb49d93724177409164821693d5a13468b985790f6edbc6831f1dfd49237756"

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
