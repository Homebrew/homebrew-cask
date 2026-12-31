cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.6.1"
  sha256 arm:   "b4c490b2bfeae3e7349b0fd19b8103e68c5a061e043f6d8ff48c691e1692d0cf",
         intel: "14f50cabd4ee6e4c61482dbd729371a948afcce85ad567893ee1f6fc9374c044"

  url "https://github.com/LibationOrg/Libation/releases/download/v#{version}/Libation.#{version}-macOS-chardonnay-#{arch}.dmg"
  name "Libation"
  desc "Audible audiobook manager and liberator"
  homepage "https://getlibation.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "Libation.app"
  binary "#{appdir}/Libation.app/Contents/MacOS/LibationCli", target: "libationcli"

  zap trash: [
    "~/Library/Application Support/CrashReporter/Libation_*.plist",
    "~/Library/Application Support/Libation",
    "~/Library/Logs/DiagnosticReports/Libation-*.ips",
    "~/Library/Preferences/org.libation.macos.plist",
  ]
end
