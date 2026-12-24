cask "raven-reader" do
  arch arm: "arm64", intel: "x64"

  version "2.4.3"
  sha256 arm:   "86d31da4750e4f9995eb8d21a87b409b7e5d33193900494c110ce55c1ecc54b2",
         intel: "7c2f3a488a8835173a6bdcbe4bab648e08cf83a6ad3d7908b3d5f727c8ba8525"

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
