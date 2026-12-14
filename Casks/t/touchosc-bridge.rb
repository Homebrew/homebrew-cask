cask "touchosc-bridge" do
  version "1.8.0.154"
  sha256 "2bb832f3653f9b56e9ad3c654c462f5bcd7c77023648a3e40f4e6ad35fb5711a"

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
