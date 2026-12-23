cask "audius" do
  version "1.5.194"
  sha256 "a5a8ce04fa2064d5e5404055f6c0842191d4eaf66fd62d8694ff5d3471d482cd"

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
