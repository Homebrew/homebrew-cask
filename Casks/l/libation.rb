cask "libation" do
  arch arm: "arm64", intel: "x64"

  version "14.3.5"
  sha256 arm:   "b9d1e58d43c06e8c1fe5b363c0126d8c4cf9675d796540b9d6ee2665c23f0935",
         intel: "4e3a5ce055532fa2abd56400fc8ba2a8e20bd2777686ee7eae22759445066027"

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
