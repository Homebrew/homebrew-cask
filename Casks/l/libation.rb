cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.3.3"
  sha256 arm:   "f2231bc44276768326f1e119a203cfc107b219038180f566c9d7a629b5aa48f1",
         intel: "1f33924674e147ffab7c6ffd05951c16b9aa608d62ae25e9386f3eab1320e17c"

  url "https://github.com/LibationOrg/Libation/releases/download/v#{version}/Libation.#{version}-macOS-chardonnay-#{arch}.dmg"
  name "Libation"
  desc "Audible audiobook manager and liberator"
  homepage "https://getlibation.com/"

  depends_on macos: :ventura

  app "Libation.app"
  binary "#{appdir}/Libation.app/Contents/MacOS/LibationCli", target: "libationcli"

  zap trash: [
    "~/Library/Application Support/CrashReporter/Libation_*.plist",
    "~/Library/Application Support/Libation",
    "~/Library/Logs/DiagnosticReports/Libation-*.ips",
    "~/Library/Preferences/org.libation.macos.plist",
  ]
end
