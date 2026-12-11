cask "opendisplay" do
  version "1.33.0"
  sha256 "b30d1c9dc99fe44a587c8e4e5d1803b81eb726563883944e8bc77b022094137b"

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
