cask "opendisplay" do
  version "1.34.0"
  sha256 "aa5dc72963f8de5a354faada9073f8706baf091ec49c2d38813cbe4280a618cc"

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
