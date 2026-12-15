cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.3"
  sha256 arm:   "047f3a2ea6f4de1a8af22ff7e47f12269d5cd47c83fe6b150834ffb195ff0fd1",
         intel: "2eefc78c81565f7731b7c20dc37819465c5515a098e333247171e4569e6ac1d6"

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
