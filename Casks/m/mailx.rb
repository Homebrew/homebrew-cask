cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.4"
  sha256 arm:   "46fa03ec9f4be4eaa9fb8385eb115d5f7317f7d3bb586189efba127919817bf5",
         intel: "78076fb217530fab0908b3e0bd7b8b0f3776483b9f0ad9a29f9d7d6e3b904853"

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
