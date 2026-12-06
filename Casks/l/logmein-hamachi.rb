cask "logmein-hamachi" do
  version "2.3.0.88,23000088"
  sha256 "892f50b3ecceb770eb9961e9b3e47ec4ddcd7f327854a03ed367673833c2cb82"

  url "https://update-cdn.logmein.com/Hamachi/osx_#{version.csv.second}/LogMeInHamachi-#{version.csv.first}.dmg"
  name "LogMeIn Hamachi"
  desc "Hosted VPN service that lets you securely extend LAN-like networks"
  homepage "https://vpn.net/"

  livecheck do
    url "https://secure.logmein.com/versioncheck_hamachi.asp?os=osx&majorosver=15"
    regex(%r{/osx[._-](\d+)/LogMeInHamachi[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[1]},#{match[0]}" }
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
