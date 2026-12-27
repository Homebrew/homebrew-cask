cask "orcaslicer" do
  version "2.5.5"
  sha256 "ff1657329ed3492f3e4f55812a50257c74f2988c6fdfcecebb7f4fd07b2ae24c"

  url "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v#{version}/OrcaSlicer_Mac_universal_V#{version}.dmg"
  name "Orca Slicer"
  desc "G-code generator for 3D printers"
  homepage "https://github.com/OrcaSlicer/OrcaSlicer"

  conflicts_with cask: "orcaslicer@nightly"
  depends_on :macos

  app "OrcaSlicer.app"

  zap trash: [
    "~/Library/Application Support/CrashReporter/OrcaSlicer_*.plist",
    "~/Library/Application Support/OrcaSlicer",
    "~/Library/Caches/com.softfever3d.orca-slicer",
    "~/Library/HTTPStorages/com.softfever3d.orcaslicer.binarycookies",
    "~/Library/Logs/DiagnosticReports/OrcaSlicer-*.ips",
    "~/Library/Preferences/com.orcaslicer.OrcaSlicer.plist",
    "~/Library/Preferences/com.softfever3d.orca-slicer.plist",
    "~/Library/Saved Application State/com.softfever3d.orca-slicer.savedState",
    "~/Library/WebKit/com.softfever3d.orca-slicer",
  ]
end
