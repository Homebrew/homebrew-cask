cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.8"
  sha256 arm:   "004f33bb444000a7732db12a2961fd75c77b4fa110c1c3d2bd040a4028f7bb04",
         intel: "590501b5cab027ed1ddd347afe8be000887e4480106276a6504ef4a76dcdf9f7"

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
