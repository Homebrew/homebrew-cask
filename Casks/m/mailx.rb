cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "02adff7eb7802a9d904fa3f08628831b80f5fe9d5d3aaae6c622b1a6cbb230b8",
         intel: "c75b1d961821fbb654f074e14e35d4d5cf3b872b0c71147cb162aa20fed0c21f"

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
