cask "prusaslicer@preview" do
  version "3.0.0-beta1"
  sha256 "37c925e8bded752191f69f3ede8545280e565fff0c5c2a9370f6ba71611caa06"

  url "https://github.com/prusa3d/PrusaSlicer/releases/download/version_#{version}/PrusaSlicer-#{version}.dmg"
  name "PrusaSlicer Preview"
  desc "G-code generator for 3D printers (RepRap, Makerbot, Ultimaker etc.)"
  homepage "https://www.prusa3d.com/slic3r-prusa-edition/"

  livecheck do
    url "https://github.com/prusa3d/PrusaSlicer.git"
    regex(/^version[._-]v?(\d+(?:\.\d+)+[._-](?:alpha|beta|rc)\d+)$/i)
    strategy :git
  end

  depends_on :macos

  app "PrusaSlicer-#{version}.app"

  zap trash: [
    "~/Library/Application Support/PrusaSlicer3-dev",
    "~/Library/Preferences/com.prusa3d.slic3r.plist",
  ]
end
