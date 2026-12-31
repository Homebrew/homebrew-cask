cask "metashapepro" do
  version "2.4.0"
  sha256 "d10d7fa8f47f40c559640556343e8bf1bf23ae1df58ae79cf51aaf2ee653cadf"

  url "https://download.agisoft.com/metashape-pro_#{version.dots_to_underscores}.dmg"
  name "Agisoft Metashape Professional Edition"
  desc "Process digital images and generate 3D spatial data"
  homepage "https://www.agisoft.com/"

  livecheck do
    url "https://www.agisoft.com/downloads/installer/"
    regex(/Metashape\s*(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "MetashapePro.app"

  uninstall quit: "com.agisoft.metashape.professional"

  zap trash: [
    "~/Library/Preferences/com.agisoft.Metashape Pro.plist",
    "~/Library/Saved Application State/com.agisoft.metashape.professional.savedState",
  ]
end
