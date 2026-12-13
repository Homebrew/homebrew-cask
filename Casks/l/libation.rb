cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.3.0"
  sha256 arm:   "bf73573194a13f0d91c7e01d42e3a7931f7be4c7925f86b86ec68e17ac171412",
         intel: "1c46993bdd347a03658be0049ca73d3a3e732d147508495c5734d2e4bbdd327d"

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
