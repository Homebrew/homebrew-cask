cask "gp-connect" do
  version "3.8.0"
  sha256 "353639edea882482563c045d1f7cfcec8cf17394d523053e0d0ab62fbb4b14b4"

  url "https://github.com/yuezk/GlobalProtect-openconnect/releases/download/v#{version}/GPConnect_#{version}_arm64.dmg"
  name "GP Connect"
  desc "Unofficial GlobalProtect VPN client"
  homepage "https://gpgui.com/"

  livecheck do
    url "https://updates.gpgui.com/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "GP Connect.app"
  binary "#{appdir}/GP Connect.app/Contents/Helpers/gpclient"

  uninstall quit: "com.yuezk.gpgui"

  zap trash: [
    "~/.config/gpclient",
    "~/Library/Application Support/gpgui",
    "~/Library/Caches/com.yuezk.gpauth",
    "~/Library/Caches/com.yuezk.gpgui",
    "~/Library/Caches/gpauth",
    "~/Library/HTTPStorages/com.yuezk.gpauth.binarycookies",
    "~/Library/HTTPStorages/com.yuezk.gpgui",
    "~/Library/HTTPStorages/gpauth.binarycookies",
    "~/Library/Preferences/com.yuezk.gpgui.plist",
    "~/Library/WebKit/com.yuezk.gpauth",
    "~/Library/WebKit/gpauth",
  ]
end
