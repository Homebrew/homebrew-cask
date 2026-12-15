cask "pruneo" do
  version "2.1.0"
  sha256 :no_check

  url "https://pruneo.app/d"
  name "Pruneo"
  desc "Disk cleaner that quarantines files before deleting them"
  homepage "https://pruneo.app/"

  livecheck do
    url "https://pruneo.app/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Pruneo.app"
  binary "#{appdir}/Pruneo.app/Contents/Helpers/pruneo"

  uninstall launchctl: "com.pruneo.app.scheduled"

  zap trash: [
    "~/.local/bin/pruneo",
    "~/Library/Application Support/CrashReporter/Pruneo_*.plist",
    "~/Library/Application Support/Pruneo",
    "~/Library/Caches/com.pruneo.app",
    "~/Library/HTTPStorages/com.pruneo.app",
    "~/Library/LaunchAgents/com.pruneo.app.scheduled.plist",
    "~/Library/Logs/DiagnosticReports/Pruneo-*.ips",
    "~/Library/Preferences/com.pruneo.app.plist",
    "~/Library/Saved Application State/com.pruneo.app.savedState",
  ]
end
