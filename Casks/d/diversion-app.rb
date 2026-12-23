cask "diversion-app" do
  arch arm: "arm64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "82171a2bf0c1cea3f8ec9ed11600e9cf6e38a29fcf0a5da6a63bd9818726d3b2",
         intel: "b3d5caaafe88d6ab216c5c708baef2120a0d721215ffd5ef749a22cd9f5722ce"

  url "https://download.todesktop.com/240506tnendbebc/Diversion%20Desktop%20#{version}-#{arch}.dmg"
  name "Diversion Desktop"
  desc "Desktop app for Diversion version control"
  homepage "https://www.diversion.dev/"

  livecheck do
    url "https://download.todesktop.com/240506tnendbebc/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on cask: "diversion"
  depends_on macos: :ventura

  app "Diversion Desktop.app"

  uninstall launchctl: [
              "diversion.darwin-amd64.agent",
              "diversion.darwin-arm64.agent",
            ],
            quit:      "com.todesktop.240506tnendbebc"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.todesktop.240506tnendbebc.sfl*",
    "~/Library/Application Support/Diversion Desktop",
    "~/Library/Caches/com.todesktop.240506tnendbebc",
    "~/Library/Caches/com.todesktop.240506tnendbebc.ShipIt",
    "~/Library/Caches/diversiondesktop-updater",
    "~/Library/Logs/Diversion Desktop",
    "~/Library/Preferences/com.todesktop.240506tnendbebc.plist",
  ]
end
