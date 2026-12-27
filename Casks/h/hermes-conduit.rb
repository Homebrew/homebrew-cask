cask "hermes-conduit" do
  version "1.2.6"
  sha256 "f5a97709cdde1942309374a3a0f9dd92ac6c019b95a8f6d7f39e8bab8f8a18b6"

  url "https://github.com/kaishi00/hermes-conduit-desktop/releases/download/v#{version}/Conduit-mac.dmg"
  name "Hermes Conduit"
  desc "Desktop client for Hermes Agent"
  homepage "https://hermesconduit.app/desktop/"

  auto_updates true
  conflicts_with cask: "psiphon-conduit"
  depends_on macos: :ventura

  app "Conduit.app"

  uninstall quit: "dev.conduit.desktop"

  zap trash: [
    "~/.conduit",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.conduit.desktop.sfl*",
    "~/Library/Application Support/Conduit",
    "~/Library/Caches/conduit-desktop-updater",
    "~/Library/Preferences/dev.conduit.desktop.plist",
  ]
end
