cask "chemdoodle" do
  arch arm: "aarch64", intel: "x64"

  version "13.0.1"
  sha256 arm:   "38d1e7a5fcd8d4a4d3ff2a404f16a2b3a51778971db127ce69f0757dc078bdb4",
         intel: "059fdb964c4e8d907d879359466d30f6350aa95743bfd29365aa69509eae87e4"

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
