cask "simplysign" do
  version "2.10.26-9.4.7.0,2.10.26-9.4.7"
  sha256 "018c4c6fbe3e81fcad59344a6d8110b7b2bdfc57d7b18df85513d32b17557bbe"

  release_version = version.csv.second || version.csv.first
  url "https://files.certum.eu/software/SimplySignDesktop/OSX/#{version.csv.first}/SimplySignDesktop-#{release_version}_prod.dmg"
  name "SimplySign Desktop"
  desc "Emulates a physical crypto card/reader for proCertum SmartSign"
  homepage "https://support.certum.eu/en/software/procertum-smartsign/"

  livecheck do
    url :homepage
    regex(%r{href=.*?/v?(\d+(?:[.-]\d+)+)/SimplySignDesktop[._-]v?(\d+(?:[.-]\d+)+)[._-]prod\.dmg}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map do |match|
        match.values_at(0, 1).uniq.join(",")
      end
    end
  end

  depends_on macos: :monterey

  pkg "SimplySignDesktop-#{version.csv.first}_signed_prod.pkg"

  uninstall launchctl: "pl.ads.SimplySignDesktop",
            quit:      [
              "pl.ads.SimplySign-Desktop",
              "pl.unizeto.pcja.SmartSign",
            ],
            pkgutil:   "pl.assecods.pkg.SimplySignDesktop-proCertumSmartSign",
            delete:    [
              "/Applications/proCertumSmartSign.app",
              "/usr/local/lib/libSimplySignPKCS.dylib",
              "/usr/local/lib/SimplySignPKCS",
            ]

  zap trash: [
    "~/Library/LaunchAgents/pl.ads.SimplySignDesktop.plist",
    "~/Library/Preferences/pl.ads.SimplySign-Desktop.plist",
    "~/Library/Preferences/pl.unizeto.pcja.SmartSign.plist",
    "~/SimplySignDesktop.xml",
  ]

  caveats do
    requires_rosetta
  end
end
