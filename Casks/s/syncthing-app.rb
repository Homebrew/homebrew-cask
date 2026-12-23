cask "syncthing-app" do
  version "2.2.0-1"
  sha256 "a67d6e753a40476c6aa8a3a2c95102082ff11e393a889a303c885d19b17d80fc"

  url "https://github.com/syncthing/syncthing-macos/releases/download/v#{version}/Syncthing-#{version}.dmg"
  name "Syncthing"
  desc "Real time file synchronisation software"
  homepage "https://syncthing.net/"

  livecheck do
    url "https://upgrades.syncthing.net/syncthing-macos/appcast.xml"
    strategy :sparkle do |item|
      item.short_version.delete_prefix("v")
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Syncthing.app"

  uninstall quit: "com.github.xor-gate.syncthing-macosx"

  zap trash: [
    "~/Library/Application Support/Syncthing*",
    "~/Library/Caches/com.github.xor-gate.syncthing-macosx",
    "~/Library/Cookies/com.github.xor-gate.syncthing-macosx.binarycookies",
    "~/Library/HTTPStorages/com.github.xor-gate.syncthing-macosx",
    "~/Library/Preferences/com.github.xor-gate.syncthing-macosx.plist",
  ]
end
