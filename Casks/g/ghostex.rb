cask "ghostex" do
  version "15.0.0"
  sha256 "e2b9abffc2fe55c85952c8f22234a665086480609453704ac996764c769f96ee"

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
