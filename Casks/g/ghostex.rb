cask "ghostex" do
  version "14.2.0"
  sha256 "dc749a3ef1ac0448fa16046c980273afef8e44112339a5f1dc0755a1042eb856"

  url "https://github.com/maddada/Ghostex/releases/download/v#{version}/ghostex-#{version}-arm64.dmg"
  name "Ghostex"
  desc "Workspace for running and reviewing multiple CLI coding agents"
  homepage "https://ghostex.dev/"

  livecheck do
    url "https://raw.githubusercontent.com/maddada/Ghostex/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ghostex.app"
  binary "#{appdir}/Ghostex.app/Contents/Resources/CLI/ghostex"

  uninstall launchctl: [
              "com.madda.ghostex.gxserver",
              "com.madda.ghostex.gxserver-login-recovery",
            ],
            quit:      "com.madda.ghostex.host"

  zap trash: [
    "~/.cache/ghostex",
    "~/.config/ghostex",
    "~/.ghostex",
    "~/.local/share/ghostex",
    "~/.local/state/ghostex",
    "~/Library/Application Support/Ghostex",
    "~/Library/Caches/com.madda.ghostex.host",
    "~/Library/Caches/com.madda.ghostex.host.editor",
    "~/Library/Caches/Ghostex",
    "~/Library/HTTPStorages/com.madda.ghostex.host",
    "~/Library/LaunchAgents/com.madda.ghostex.gxserver-at-login.plist",
    "~/Library/LaunchAgents/com.madda.ghostex.gxserver-login-recovery.plist",
    "~/Library/LaunchAgents/com.madda.ghostex.gxserver.plist",
    "~/Library/Logs/Ghostex",
    "~/Library/Preferences/com.madda.ghostex.host.plist",
    "~/Library/Saved Application State/com.madda.ghostex.host.savedState",
    "~/Library/WebKit/com.madda.ghostex.host",
    "~/Library/WebKit/com.madda.ghostex.host.editor",
  ]
end
