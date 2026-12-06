cask "chemdoodle" do
  arch arm: "aarch64", intel: "x64"

  version "13.0.0"
  sha256 arm:   "e9ebadff0605f784554f3a7c3f64832d362971ff2da349f32e1646dbd36085ef",
         intel: "9427a03c2d9266fce391c09831f9647acaa4f9b82be69f075ebed84ddda761ae"

  url "https://www.ichemlabs.com/downloads/ChemDoodle-macos-#{arch}-#{version}.dmg"
  name "ChemDoodle"
  name "ChemDoodle 2D"
  desc "2D chemical drawing, publishing and informatics"
  homepage "https://www.ichemlabs.com/"

  livecheck do
    url "https://www.ichemlabs.com/download#chemdoodle/osx-installation-instructions/"
    regex(%r{href=.*?/ChemDoodle[._-]macos[._-]#{arch}[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
  end

  depends_on :macos

  suite "ChemDoodle"

  zap trash: "~/Library/Saved Application State/com.iChemLabs.ChemDoodle.savedState"
end
