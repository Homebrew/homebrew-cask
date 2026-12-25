cask "hermes-conduit" do
  version "1.2.5"
  sha256 "7ee42da1a1daab12b399cf3101beb243cf435b2e1deb27619fcee018d4e0e2b9"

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
