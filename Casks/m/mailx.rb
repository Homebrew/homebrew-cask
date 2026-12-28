cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.14"
  sha256 arm:   "dafea0cb0dbe196d3ba7da0b3ca1748a5bd6245c0b19cfcbc62afc0e4b2e1c54",
         intel: "69a48d3e1833a0f6cfd885630c623cbbb3e7670ce6a5e9ef772f42f23e8b55ad"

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
