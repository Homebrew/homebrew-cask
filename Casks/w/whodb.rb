cask "whodb" do
  version "0.142.0"
  sha256 "8118a840e89427459730646b3463b5e70859f01a2a228b6e3eebe64f8299b9b2"

  url "https://github.com/clidey/whodb/releases/download/#{version}/whodb.dmg"
  name "WhoDB"
  desc "Database management tool with AI-powered features"
  homepage "https://github.com/clidey/whodb"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "WhoDB Community.app"

  zap trash: [
    "~/Library/Application Support/whodb",
    "~/Library/Caches/com.clidey.whodb",
    "~/Library/Preferences/com.clidey.whodb.plist",
    "~/Library/Saved Application State/com.clidey.whodb.savedState",
    "~/Library/WebKit/com.clidey.whodb",
  ]
end
