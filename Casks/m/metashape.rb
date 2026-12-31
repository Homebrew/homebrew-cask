cask "metashape" do
  version "2.4.0"
  sha256 "00c8e4030f15db0febec2c80819d2ba1cd4432e8eb7fb6a676f93dfce0fbb42b"

  url "https://download.agisoft.com/metashape_#{version.dots_to_underscores}.dmg"
  name "Agisoft Metashape Standard Edition"
  desc "Process digital images and generate 3D spatial data"
  homepage "https://www.agisoft.com/"

  livecheck do
    url "https://www.agisoft.com/downloads/installer/"
    regex(/Metashape\s*(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "Metashape.app"

  uninstall quit: "com.agisoft.metashape.standard"

  zap trash: [
    "~/Library/Preferences/com.agisoft.Metashape.plist",
    "~/Library/Saved Application State/com.agisoft.metashape.standard.savedState",
  ]
end
