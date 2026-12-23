cask "prusaslicer" do
  version "2.9.8"
  sha256 "5197755e24f3f11d354b8920b95dbaed20049ad4cea70656d2a7f7e98171a2c3"

  url "https://github.com/prusa3d/PrusaSlicer/releases/download/version_#{version}/PrusaSlicer-#{version}.dmg"
  name "PrusaSlicer"
  desc "G-code generator for 3D printers (RepRap, Makerbot, Ultimaker etc.)"
  homepage "https://www.prusa3d.com/slic3r-prusa-edition/"

  livecheck do
    url "https://files.prusa3d.com/wp-content/uploads/repository/PrusaSlicer-settings-master/live/PrusaSlicer.version"
    regex(/release\s*=\s*v?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "PrusaSlicer.app"

  uninstall quit: "com.prusa3d.slic3r/"

  zap trash: [
    "~/Library/Application Support/PrusaSlicer",
    "~/Library/Preferences/com.prusa3d.slic3r",
    "~/Library/Saved Application State/com.prusa3d.slic3r.savedState",
  ]
end
