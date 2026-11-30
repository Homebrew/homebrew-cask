cask "logmein-hamachi" do
  version "2.3.0.82"
  sha256 :no_check

  url "https://secure.logmein.com/LogMeInHamachi.zip"
  name "LogMeIn Hamachi"
  desc "Hosted VPN service that lets you securely extend LAN-like networks"
  homepage "https://vpn.net/"

  livecheck do
    url :url
    strategy :extract_plist do |items|
      items["com.logmein.hamachiinstaller"]&.version
    end
  end

  depends_on :macos

  installer manual: "LogMeInHamachiInstaller.app"

  uninstall script: {
    executable: "/Applications/LogMeIn Hamachi Uninstaller.app/Contents/Resources/uninstaller.sh",
    sudo:       true,
  }

  zap trash: [
    "/Library/Application Support/LogMeIn Hamachi",
    "~/Library/Application Support/LogMeIn Hamachi",
  ]
end
