cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.98.1"
  sha256 arm:   "aade97a87f5499b1e5e51c0bb71a0419fcb270d9b26e735bcb7cc2b46772d260",
         intel: "b822d6a27cd87c431035e5cef63c210bedb93f81817f3624284395e2bb44ec4a"

  url "https://github.com/openbot-hub/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Desktop workspace for persistent AI agents"
  homepage "https://openbot.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.openbot.desktop.sfl*",
    "~/Library/Application Support/OpenBot",
    "~/Library/Caches/app.openbot.desktop",
    "~/Library/Caches/app.openbot.desktop.ShipIt",
    "~/Library/HTTPStorages/app.openbot.desktop",
    "~/Library/Preferences/app.openbot.desktop.plist",
    "~/Library/Saved Application State/app.openbot.desktop.savedState",
  ]
end
