cask "raven-reader" do
  arch arm: "arm64", intel: "x64"

  version "2.4.0"
  sha256 arm:   "127b7626bbd25b4c06ef12703fd857e72c6068a15750e35fcd3aed3cd6d24f11",
         intel: "10c842d35188e3ec2097877324c668ae576b38ff46fca564c4d248e364568d6f"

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
