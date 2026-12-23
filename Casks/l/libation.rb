cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.3.4"
  sha256 arm:   "cfac3496aafd0b752ec8fe0e2b6fb32dc0238d7a4147ce3c5881a5258ffb4cee",
         intel: "1ef4dfb17216ccc9abdda1907648696c7e3a43cd39b4d586f9d432320e79b952"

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
