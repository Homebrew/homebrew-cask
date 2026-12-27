cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.96.7"
  sha256 arm:   "379e98f7b0e14495527fc4880ae2a2a841e0fa4ee8f5a46552a820d968b38ea1",
         intel: "63f26aa38af7890fd5f89184f1e7c2e48b4d260bc517dcc2f52a66bf7deb0a3b"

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
