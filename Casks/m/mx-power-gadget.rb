cask "mx-power-gadget" do
  version "1.6.5"
  sha256 :no_check

  url "https://www.seense.com/menubarstats/mxpg/updateapp/mxpg.zip"
  name "Mx Power Gadget"
  desc "Power management and monitoring for Apple Mx processors"
  homepage "https://www.seense.com/menubarstats/mxpg/"

  livecheck do
    url "https://www.seense.com/menubarstats/mxpg/updateapp/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :sequoia

  app "Mx Power Gadget.app"

  zap trash: [
    "~/Library/Application Support/CrashReporter/Mx Power Gadget_*.plist",
    "~/Library/Caches/com.fabriceleyne.MxPowerGadget",
    "~/Library/Logs/DiagnosticReports/Mx Power Gadget-*.ips",
    "~/Library/Preferences/com.fabriceleyne.MxPowerGadget.plist",
  ]
end
