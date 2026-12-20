cask "raven-reader" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "ada6f78c806c99be4637545274801725027a5dad33e819db8090bbd5cf6d4a6b",
         intel: "cd93ab669c21ad62c27f1f65f7ce1a9fb8ecc3ef1bdcff6dd677663fe2be7acc"

  url "https://github.com/mrgodhani/raven-reader/releases/download/v#{version}/raven-reader-#{version}-#{arch}.dmg"
  name "Raven Reader"
  desc "News reader with flexible settings"
  homepage "https://ravenreader.app/"

  auto_updates true
  depends_on macos: :ventura

  app "Raven Reader.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.ravenreader.sfl*",
    "~/Library/Application Support/Raven Reader",
    "~/Library/Caches/app.ravenreader",
    "~/Library/Caches/app.ravenreader.ShipIt",
    "~/Library/Caches/org.helloefficiency.ravenreader",
    "~/Library/Caches/org.helloefficiency.ravenreader.ShipIt",
    "~/Library/Caches/raven-reader-updater",
    "~/Library/Logs/Raven Reader",
    "~/Library/Preferences/app.ravenreader.plist",
    "~/Library/Preferences/org.helloefficiency.ravenreader.plist",
    "~/Library/Saved Application State/app.ravenreader.savedState",
    "~/Library/Saved Application State/org.helloefficiency.ravenreader.savedState",
  ]
end
