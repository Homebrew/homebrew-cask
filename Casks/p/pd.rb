cask "pd" do
  version "0.57-1"
  sha256 "e62e3f76f7c86e44ede7e2f69424cdb523fb31fcd1aeda6555cfb994cbad424b"

  url "https://msp.ucsd.edu/Software/pd-#{version}.macos.zip"
  name "Pd"
  desc "Visual programming language for multimedia"
  homepage "https://msp.ucsd.edu/software.html"

  livecheck do
    url :homepage
    regex(/pd[._-]v?(\d+(?:\.\d+)+-\d+)\.macos\.zip/i)
  end

  depends_on :macos

  app "Pd-#{version}.app"

  postflight_steps do
    set_permissions "Pd-{{version}}.app", "u+w", base: :appdir
  end

  uninstall quit: "info.puredata.pd.pd-gui"

  zap trash: [
    "~/Library/Preferences/info.puredata.pd.pd-gui.plist",
    "~/Library/Preferences/org.puredata.pd.pd-gui.plist",
    "~/Library/Saved Application State/org.puredata.pd.pd-gui.savedState",
  ]
end
