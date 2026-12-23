cask "dante-virtual-soundcard" do
  version "4.5.2.3"
  sha256 "8d23b26a1b8b6601f4c5dc370bfcfea7558ec18c297992306830d0205d571a1c"

  url "https://audinate-software-updates.sgp1.cdn.digitaloceanspaces.com/DanteVirtualSoundcard/#{version.major}/#{version.major_minor}/macOS/DVS-#{version}_macos.dmg"
  name "Dante Virtual Soundcard"
  desc "Software audio interface for Dante audio networks"
  homepage "https://www.getdante.com/products/software-essentials/dante-virtual-soundcard/"

  livecheck do
    url "https://audinate.jfrog.io/artifactory/ad8-software-updates-prod/DanteVirtualSoundcard/appcast/macOS/DanteVirtualSoundcard-macOS.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on :macos

  pkg "DanteVirtualSoundcard.pkg"

  # The package's scripts skip their interactive prompts when this file exists
  # (as the vendor's own dvs_silent_install.sh does); they delete it when done
  preflight_steps do
    touch "/tmp/DVS_silent_install"
  end

  uninstall launchctl: "com.audinate.dante.DanteVirtualSoundcard",
            quit:      "com.audinate.DanteVirtualSoundcard",
            pkgutil:   [
              "com.audinate.dante.pkg.dvs.DanteVirtualSoundcard",
              "com.audinate.dante.pkg.dvs.ui",
            ],
            delete:    [
              "/Applications/Dante Virtual Soundcard.app",
              "/Library/Application Support/Audinate/DanteVirtualSoundcard",
              "/Library/Audio/Plug-Ins/HAL/DvsAudioPlugIn.driver",
              "/Library/LaunchDaemons/com.audinate.dante.DanteVirtualSoundcard.plist",
            ]

  zap trash: [
    "/Library/Logs/Audinate/DanteVirtualSoundcard",
    "/Library/Preferences/com.audinate.dante.apec.conf",
    "/Library/Preferences/com.audinate.dante.dvs.ddm.conf",
    "/Library/Preferences/com.audinate.dante.dvs.device_data",
    "/Library/Preferences/com.audinate.dante.dvs.lic",
    "/Library/Preferences/com.audinate.dante.dvs.plist",
    "/Library/Preferences/com.audinate.dante.ptp.conf",
    "~/Library/Application Support/dante-software-license",
    "~/Library/Caches/dante-software-license",
    "~/Library/HTTPStorages/com.audinate.DanteVirtualSoundcard",
    "~/Library/Preferences/com.audinate.DanteVirtualSoundcard.plist",
    "~/Library/Saved Application State/com.audinate.DanteVirtualSoundcard.savedState",
    "~/Library/WebKit/com.audinate.DanteVirtualSoundcard",
  ]

  caveats do
    reboot
  end
end
