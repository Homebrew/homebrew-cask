cask "ti-connect-ce" do
  version "6.0.4.688"
  sha256 "3412d77aace33a6ef7f520a8013797fe1d509c1bdcfd24c149459a165c2cc360"

  url "https://d13g8g4x8s9rc1.cloudfront.net/downloads/files/cdn/ti-connect/#{version.major_minor_patch}/TIConnectCE-#{version}.dmg"
  name "TI Connect™ CE"
  desc "Connectivity software for the TI-84 Plus family of graphing calculators"
  homepage "https://education.ti.com/en/products/computer-software/ti-connect-ce-sw.html"

  livecheck do
    url "https://education.ti.com/en/software/details/en/68CEDD34FDC94622B4DBD173E6A0D8C3/swticonnectcesoftwareformacintosh.html"
    regex(/href=.*?TIConnectCE[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  app "TI Connect CE.app"

  uninstall quit: "com.ti.et.elg.tiConnect.TIConnectApplication"

  zap trash: [
    "~/Library/Logs/Texas Instruments/TI Connect CE",
    "~/Library/Preferences/com.ti.et.elg.tiConnect.TIConnectApplication.plist",
    "~/Library/Saved Application State/com.ti.et.elg.tiConnect.TIConnectApplication.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
