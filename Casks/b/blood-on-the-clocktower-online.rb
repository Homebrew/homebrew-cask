cask "blood-on-the-clocktower-online" do
  arch arm: "aarch64", intel: "x64"

  version "3.58.3"
  sha256 arm:   "f29aa14bf6cf9cb2d123922d0b42e13934f540d7a2144277f72b672447caac9b",
         intel: "396225c62da7457fddebd71ba466aeb393502b2705b3562403ff93234f475a37"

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
