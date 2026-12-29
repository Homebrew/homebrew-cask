cask "veepn" do
  version "2.4.5"
  sha256 "36c1a164acd2148b8ee2e1425871247f40c712df5681d5458f2c3220a0738498"

  url "https://download.veepn.com/mac/VeePN_v#{version}.dmg"
  name "VeePN"
  desc "VPN client"
  homepage "https://veepn.com/vpn-apps/vpn-for-mac/"

  livecheck do
    url "https://download.veepn.com/mac/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :ventura

  app "VeePN.app"

  uninstall launchctl: "com.veepn.macos.helper",
            delete:    "/Library/PrivilegedHelperTools/com.veepn.macos.helper"

  zap trash: [
    "~/Library/Application Support/com.veepn.macos.direct",
    "~/Library/Caches/com.veepn.macos.direct",
    "~/Library/HTTPStorages/com.veepn.macos.direct",
    "~/Library/Preferences/4KQR4QVSRS.4KQR4QVSRS.com.veepn.macos.direct.plist",
    "~/Library/Preferences/com.veepn.macos.direct.plist",
    "~/Library/Preferences/group.com.veepn.macos.direct.firebase.plist",
    "~/Library/WebKit/com.veepn.macos.direct",
  ]
end
