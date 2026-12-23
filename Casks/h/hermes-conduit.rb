cask "hermes-conduit" do
  version "1.2.3"
  sha256 "215561036ef589df91ed79a5d74ecb1046391e18aaef338216b497408cd9b2ab"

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
