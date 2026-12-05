cask "syncthing-app" do
  version "2.1.7-1"
  sha256 "308e3d085a523bff123edeaa83d955aa066898f6efe57c5680761a9f557bc5f1"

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
