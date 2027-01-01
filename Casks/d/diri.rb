cask "diri" do
  version "2.0.24"
  sha256 "bb31da68a0d19b46254df9c868afe3f440b31fdb3fb60284158da8f19b8db08b"

  url "https://github.com/cristicretu/diri/releases/download/v#{version}/diri-#{version}-universal.dmg"
  name "diri"
  desc "Terminal workspace for running coding agents in parallel"
  homepage "https://diri.sh/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  app "diri.app"

  uninstall launchctl: [
    "com.dirijor.diri.wake",
    "dev.diri-odin.daemon.*",
  ]

  # ~/Library/Application Support/Dirijor is intentionally not zapped: it is the
  # daemon's state (sessions, saved agent logins, notes the user wrote) and is
  # shared with the legacy Dirijor.app, so it is left out entirely for now.
  zap trash: [
    "~/Library/Application Support/CrashReporter/diri-odin_*.plist",
    "~/Library/Application Support/diri",
    "~/Library/Caches/com.dirijor.diri",
    "~/Library/Caches/diri",
    "~/Library/HTTPStorages/com.dirijor.diri",
    "~/Library/HTTPStorages/com.dirijor.diri.binarycookies",
    "~/Library/Logs/DiagnosticReports/diri-odin-*.ips",
    "~/Library/Preferences/com.dirijor.diri.plist",
    "~/Library/Saved Application State/com.dirijor.diri.savedState",
    "~/Library/WebKit/com.dirijor.diri",
  ]
end
