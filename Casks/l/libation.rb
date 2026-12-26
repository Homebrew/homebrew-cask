cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.3.6"
  sha256 arm:   "8d9fa0dbe5982e93be8d81592d1e62c6717f8b84f88c7d8c1e035d3243aa1eb3",
         intel: "f3c6d4fff290cefb9bbcaefbb7eebed72220e97ee5dea960e13b42439556ec4a"

  url "https://github.com/LibationOrg/Libation/releases/download/v#{version}/Libation.#{version}-macOS-chardonnay-#{arch}.dmg"
  name "Libation"
  desc "Audible audiobook manager and liberator"
  homepage "https://getlibation.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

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
