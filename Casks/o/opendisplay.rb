cask "opendisplay" do
  version "1.31.0"
  sha256 "f25f412e52db9baeb057c8b2e22fb916bd57756b042874d162a113353e69a908"

  url "https://github.com/peetzweg/opendisplay/releases/download/v#{version}/OpenDisplay.dmg"
  name "OpenDisplay"
  desc "Second-display utility for iPhone and iPad over USB and Wi-Fi"
  homepage "https://opendisplay.app/"

  auto_updates true
  depends_on macos: :sonoma

  app "OpenDisplay.app"

  uninstall quit: "com.peetzweg.opensidecar.mac"

  zap trash: [
    "~/Library/Caches/com.peetzweg.opensidecar.mac",
    "~/Library/HTTPStorages/com.peetzweg.opensidecar.mac",
    "~/Library/Logs/OpenDisplay",
    "~/Library/Preferences/com.peetzweg.opensidecar.mac.plist",
  ]
end
