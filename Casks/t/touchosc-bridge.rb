cask "touchosc-bridge" do
  version "1.8.0.155"
  sha256 "4b7f9a72536741114f077fd15d1e91fb19a1a3aa6bdd265813a21131161db9f9"

  url "https://hexler.net/pub/touchosc/touchosc-bridge-#{version}-macos.dmg"
  name "TouchOSC Bridge"
  desc "Modular touch control surface bridge for OSC & MIDI"
  homepage "https://hexler.net/touchosc"

  livecheck do
    url "https://hexler.net/touchosc/bridge-releases"
    regex(%r{href=.*?/touchosc[._-]bridge[._-]v?(\d+(?:\.\d+)+)[._-]macos\.dmg}i)
  end

  depends_on :macos

  app "TouchOSC Bridge.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/net.hexler.touchoscbridge.sfl*",
    "~/Library/Preferences/net.hexler.TouchOSCBridge.plist",
  ]
end
