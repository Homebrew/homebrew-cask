cask "foqos" do
  version "0.1.6"
  sha256 "c8d9aa360d2402ff3eee99033abf49c8164168cd6a20522f424a2d32be08102e"

  url "https://github.com/awaseem/foqos/releases/download/mac-v#{version}/Foqos-for-Mac-#{version}.dmg"
  name "Foqos"
  desc "App blocker with NFC and QR code unlocks"
  homepage "https://github.com/awaseem/foqos"

  livecheck do
    url "https://raw.githubusercontent.com/awaseem/foqos/main/appcast-macos.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Foqos for Mac.app"

  zap trash: [
    "~/Library/Application Scripts/dev.ambitionsoftware.foqos.mac",
    "~/Library/Containers/dev.ambitionsoftware.foqos.mac",
  ]
end
