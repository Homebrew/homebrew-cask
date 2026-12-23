cask "surfshark" do
  version "4.32.0,4801"
  sha256 "a7c0a7f559c2e2e1fc15438e9b3c47274edebdf45e931f3223190e13ca0f93b0"

  url "https://downloads.surfshark.com/macOS/stable/#{version.csv.first}/#{version.csv.second}/Surfshark.dmg"
  name "Surfshark"
  desc "VPN client for secure internet access and private browsing"
  homepage "https://surfshark.com/"

  livecheck do
    url "https://downloads.surfshark.com/macOS/stable/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "Surfshark.app"

  uninstall launchctl: "com.surfshark.vpnclient.macos.direct.launchAgent"

  zap trash: [
    "~/Library/Application Scripts/com.surfshark.vpnclient.macos*",
    "~/Library/Application Scripts/YHUG37CKN8.com.surfshark.vpn.direct",
    "~/Library/Application Support/com.surfshark.vpnclient.macos.direct",
    "~/Library/Application Support/CrashReporter/Surfshark.OpenVPN_*.plist",
    "~/Library/Caches/com.surfshark.vpnclient.macos.direct",
    "~/Library/Containers/com.surfshark.vpnclient.macos*",
    "~/Library/Group Containers/YHUG37CKN8.com.surfshark.vpn",
    "~/Library/Group Containers/YHUG37CKN8.com.surfshark.vpn.direct",
    "~/Library/HTTPStorages/com.surfshark.vpnclient.macos.direct*",
    "~/Library/Preferences/com.surfshark.vpnclient.macos.direct.plist",
    "~/Library/Saved Application State/com.surfshark.vpnclient.macos.savedState",
  ]
end
