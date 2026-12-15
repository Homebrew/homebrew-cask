cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.3.1"
  sha256 arm:   "8729774ee75aceedfa2b6fb513a871d5ef63d5e65b5abe41e2ec6cd33059c256",
         intel: "f4b689e62a9249323c58869800cedb489579f923f9d25d56a570708bd30df036"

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
