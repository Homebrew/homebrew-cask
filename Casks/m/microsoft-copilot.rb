cask "microsoft-copilot" do
  version "158.0.4370.63,8870ff3a-80f8-45b2-b6b6-300eef6556e1"
  sha256 "4a96f85bb675904b3bb879bf8d45e2720018d72b5525e3fb9dc9365856cf5515"

  url "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/#{version.csv.second}/Copilot-#{version.csv.first}.pkg"
  name "Microsoft Copilot"
  name "Microsoft Copilot"
  desc "AI assistant"
  homepage "https://www.microsoft.com/en-us/copilot/download-copilot-app"

  livecheck do
    url "https://go.microsoft.com/fwlink/?linkid=2325114"
    regex(%r{/([^/]+)/Copilot[._-]v?(\d+(?:\.\d+)+)\.pkg}i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      "#{match[2]},#{match[1]}"
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  pkg "Copilot-#{version.csv.first}.pkg"

  uninstall launchctl: [
              "com.microsoft.copilot.undockedhost",
              "com.microsoft.EdgeUpdater.wake.system",
            ],
            pkgutil:   "com.microsoft.m365copilot"

  zap trash: [
    "/Library/Application Support/Microsoft/Copilot",
    "/Library/Logs/Microsoft/copilotinstall.log",
    "~/Library/Application Scripts/com.microsoft.m365copilot",
    "~/Library/Containers/com.microsoft.m365copilot",
    "~/Library/Group Containers/UBF8T346G9.com.microsoft.copilot.shared",
    "~/Library/Preferences/com.microsoft.copilot.dockmigration.plist",
    "~/Library/Preferences/com.microsoft.copilot.installmarker.plist",
    "~/Library/Preferences/com.microsoft.m365copilot.plist",
    "~/Library/WebKit/com.microsoft.m365copilot",
  ]
end
