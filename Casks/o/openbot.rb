cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.97.0"
  sha256 arm:   "b92a2dbdb78b44073db1de4c0339242d775a3f1c0aad5b63ef9daded5dc5fbec",
         intel: "2136127b17734b4266e05cb78fa249181cb52c0bac6e4e20050b94b5be721975"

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
