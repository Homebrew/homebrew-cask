cask "microsoft-copilot" do
  version "159.0.4402.72,d8854026-873c-47bf-82bd-966a20710c9e"
  sha256 "60152f5287fc97955fe77d769dee611417b75fe74cb88861b1a3f30a7603b973"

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
  depends_on macos: :ventura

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
