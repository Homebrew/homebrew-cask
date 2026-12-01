cask "whodb" do
  version "0.141.0"
  sha256 "e6f963d7ec103c44d0c07fc6006f0b618f0ee03e7c7286bc21d059ad278ff6f5"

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
