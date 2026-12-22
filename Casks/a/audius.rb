cask "audius" do
  version "1.5.192"
  sha256 "8083c893287b000a94d1f4a6ff025f98f3eaba17e2736c14373aed8039cc6839"

  url "https://download.audius.co/Audius-#{version}-arm64.dmg"
  name "Audius"
  desc "Music streaming and sharing platform"
  homepage "https://audius.co/"

  livecheck do
    url "https://download.audius.co/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Audius.app"

  zap trash: [
    "~/Library/Application Support/Audius",
    "~/Library/Application Support/Caches/audius-client-updater",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/co.audius.app.sfl*",
    "~/Library/Caches/audius-client-updater",
    "~/Library/Logs/Audius",
    "~/Library/Preferences/co.audius.app.plist",
    "~/Library/Saved Application State/co.audius.app.savedState",
  ]
end
