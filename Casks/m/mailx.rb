cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.1"
  sha256 arm:   "7dcbe5399735cd44766c9a46e4e97480c0d4791999aa7796cec142925f2528c0",
         intel: "ce8315eff05432f8ddb520496b6e47989ce4e4011955ce0b643b8f261480cef3"

  url "https://github.com/GuqierMcl/MailX/releases/download/v#{version}/MailX_#{version}_macos-#{arch}.dmg"
  name "MailX"
  desc "Email client"
  homepage "https://mailxapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "MailX.app"

  zap launchctl: "com.mailxapp.desktop.autostart",
      trash:     [
        "~/Library/Application Support/com.mailxapp.desktop",
        "~/Library/Application Support/MailX",
        "~/Library/Caches/com.mailxapp.desktop",
        "~/Library/LaunchAgents/com.mailxapp.desktop.autostart.plist",
        "~/Library/Preferences/com.mailxapp.desktop.plist",
        "~/Library/WebKit/com.mailxapp.desktop",
      ]
end
