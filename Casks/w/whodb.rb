cask "whodb" do
  version "0.144.0"
  sha256 "4f4e3cfd768af17766b0202091cfe7e6abd09c3025f2d50c1d842389573d72e6"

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
