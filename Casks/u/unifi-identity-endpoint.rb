cask "unifi-identity-endpoint" do
  version "4.3.1,e865b05d-36eb-5c7c-9f76-a9499f19b3fe,7b02"
  sha256 "5bea765c8335bcef9a70f0033cd38263f8a8efb3a6137b8c1d37b80cc314a1d4"

  url "https://fw-download.ubnt.com/data/uid-identity-standard-desktop-app/#{version.csv.third}-macOS-#{version.csv.first}-#{version.csv.second}.pkg"
  name "UniFi Identity Endpoint"
  desc "License free Wi-Fi, VPN, and Access Application for Organizations"
  homepage "https://www.ui.com/identity"

  livecheck do
    url "https://download.uid.ui.com/?app=DESKTOP-IDENTITY-STANDARD-MACOS"
    regex(/(\w+)[._-]macOS[._-](\d+(?:\.\d+)+)[._-](\h{8}-\h{4}-\h{4}-\h{4}-\h{12})/i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      "#{match[2]},#{match[3]},#{match[1]}"
    end
  end

  auto_updates true
  depends_on :macos

  pkg "UniFi Endpoint.pkg"

  uninstall launchctl: [
              "application.com.ui.uid.standard-desktop.93942643.93942648",
              "com.ui.uid.standard-desktop.privilegedtool",
              "com.ui.uid.standard-desktop.startup",
            ],
            quit:      "com.ui.uid.standard-desktop",
            pkgutil:   "com.ui.uid.standard-desktop",
            delete:    "/Applications/UniFi Endpoint.app"

  zap trash: [
    "~/Library/Application Support/com.ui.uid.standard-desktop",
    "~/Library/Caches/com.ui.uid.standard-desktop",
    "~/Library/HTTPStorages/com.ui.uid.standard-desktop",
    "~/Library/Logs/com.ui.uid.standard-desktop",
    "~/Library/Preferences/com.ui.uid.standard-desktop.plist",
  ]
end
