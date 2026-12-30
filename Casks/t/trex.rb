cask "trex" do
  version "2.1.0"
  sha256 "436e756e0fe1803eba6d8825ba9dc449f2d27f229ff007ef19aadc8fa3e1df21"

  url "https://github.com/amebalabs/TRex/releases/download/v#{version}/TRex-#{version}.zip"
  name "TRex"
  desc "Easy to use text extraction tool"
  homepage "https://github.com/amebalabs/TRex/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "TRex.app"

  zap trash: [
    "~/Library/Application Scripts/com.ameba.TRex-LaunchAtLoginHelper",
    "~/Library/Application Scripts/X93LWC49WV.TRex.preferences",
    "~/Library/Application Support/TRex",
    "~/Library/Caches/com.ameba.TRex",
    "~/Library/Containers/com.ameba.TRex-LaunchAtLoginHelper",
    "~/Library/Group Containers/X93LWC49WV.TRex.preferences",
    "~/Library/HTTPStorages/com.ameba.TRex",
    "~/Library/Preferences/com.ameba.TRex.plist",
  ]
end
