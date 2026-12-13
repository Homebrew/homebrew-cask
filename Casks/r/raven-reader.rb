cask "raven-reader" do
  arch arm: "arm64", intel: "x64"

  version "2.0.6"
  sha256 arm:   "b9d7b345e8741ded4ca86091357113a9b66d62bba469f20a497d4914778cc2dc",
         intel: "32b5c6fd45e6f493a892bb5ce71836ca3f455f460a52686ba1d5abb9e6fcdca1"

  url "https://github.com/mrgodhani/raven-reader/releases/download/v#{version}/raven-reader-#{version}-#{arch}.dmg"
  name "Raven Reader"
  desc "News reader with flexible settings"
  homepage "https://ravenreader.app/"

  auto_updates true
  depends_on macos: :ventura

  app "Raven Reader.app"

  zap trash: [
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
