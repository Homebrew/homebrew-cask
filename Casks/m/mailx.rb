cask "mailx" do
  arch arm: "arm64", intel: "x64"

  version "0.9.12"
  sha256 arm:   "efb57edb525570e6b91f4c9cf85425f13eef10eb38b14b68e158fe9a5c3d9a35",
         intel: "4784a52cfff713351cc6ed80a373f6440ff2be275b0a0e3f525a9ee8fd85c86c"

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
