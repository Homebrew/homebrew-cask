cask "blood-on-the-clocktower-online" do
  arch arm: "aarch64", intel: "x64"

  version "3.58.4"
  sha256 arm:   "1075e2ef70a4966bae9eeef970362d375741218390045c012e05c0147cb4b4f5",
         intel: "511a15127c9bd813664a75a0ee87b7576c3c3276a915a2e3465dfa12c3d5c95c"

  url "https://github.com/ThePandemoniumInstitute/botc-release/releases/download/v#{version}/Blood.on.the.Clocktower.Online_#{version}_#{arch}.dmg"
  name "Blood on the Clocktower Online"
  desc "Client for the game Blood on the Clocktower"
  homepage "https://bloodontheclocktower.com/"

  depends_on :macos

  app "Blood on the Clocktower Online.app"

  zap trash: [
    "~/Library/Application Support/botc-app",
    "~/Library/Application Support/com.thepandemoniuminstitute.botc-app",
    "~/Library/Application Support/com.thepandemoniuminstitute.botc.app",
    "~/Library/Caches/com.thepandemoniuminstitute.botc-app",
    "~/Library/Caches/com.thepandemoniuminstitute.botc.app",
    "~/Library/HTTPStorages/com.thepandemoniuminstitute.botc-app.binarycookies",
    "~/Library/Saved Application State/com.thepandemoniuminstitute.botc.app.savedState",
    "~/Library/WebKit/com.thepandemoniuminstitute.botc-app",
    "~/Library/WebKit/com.thepandemoniuminstitute.botc.app",
  ]
end
