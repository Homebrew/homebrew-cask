cask "raven-reader" do
  arch arm: "arm64", intel: "x64"

  version "2.0.8"
  sha256 arm:   "12aa95c8182e5ec97a3ad71eab4eca9eeba0368cbad132f2473fa474f4636ec5",
         intel: "d2c38a6cde9d1d650961f639e6017b36ce7ed74bd6df451480ead7a026e1f948"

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
