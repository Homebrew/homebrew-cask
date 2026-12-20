cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.6"
  sha256 arm:   "168d51dfe77c0fe017b2e1b5cc41e325fdcfa5e3337a5473dfd1dba2b7ca181d",
         intel: "3ca36fadf185136cbfa9dcb75aa2c53efc13e19bf50e82a4f8de9f9a0f05e047"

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
