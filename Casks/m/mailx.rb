cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.2"
  sha256 arm:   "6b35c9fcaec066d3293398e2ccc0fb019d56fa8a8de81634c29d8c852d50b7e1",
         intel: "b918cedcd7f71e87f46f975dd651f6133364559d22b8c2a770d8373253fc8cd0"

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
