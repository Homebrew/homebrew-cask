cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.96.8"
  sha256 arm:   "72270e537c64856c3d52db39a870b27781c15215394ca6186e605c7936a25858",
         intel: "872e6714e51c1f8ef98f15406179f1f1898251dfb7a1e511541f0278314feed8"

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
