cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.98.0"
  sha256 arm:   "38f91a4d6ba5bfa562b91a3cd336f226d666b672b3b705e29a2f951646f0deeb",
         intel: "5e4857aa0a4cf99826c4be999aab2d0593de1cc5d1478bd646c3393713df9cc2"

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
