cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "9ed9c4eb6f8f3e6658f9ae141d1867f54aa87bb0c808e6d74c1f1b40a3b4b2dc",
         intel: "f704925063b416444c8677492fcfee7d7d06b7e582c9551791fefb1984cf216d"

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
