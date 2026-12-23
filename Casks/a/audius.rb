cask "audius" do
  version "1.5.195"
  sha256 "917440a4efc171ab84be160af3e2518dc82ada89faf161a382f0c877ab6ba69a"

  url "https://download.audius.co/Audius-#{version}-universal.dmg"
  name "Audius"
  desc "Music streaming and sharing platform"
  homepage "https://audius.co/"

  livecheck do
    url "https://download.audius.co/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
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
