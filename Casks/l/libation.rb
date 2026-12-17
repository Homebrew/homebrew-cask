cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.3.2"
  sha256 arm:   "843bb2e80d6eac9b295793dcea9d73f4449c1bdd5738894eb2e29a3e9a8db612",
         intel: "6b144f278517358970db9bc9f91bb7fd38b28ee7bbe8ff2190b31686ab887a58"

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
