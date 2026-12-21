cask "sitala" do
  version "3.0.0"
  sha256 "4dd6cc7d7a841668e92ea5c4312451101969ae78a25bd56453bfc347629f061d"

  url "https://decomposer.de/sitala/releases/Sitala-#{version}.dmg"
  name "Sitala"
  desc "Drum sampler plugin and standalone app"
  homepage "https://decomposer.de/sitala/"

  livecheck do
    url :homepage
    regex(/Sitala-(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on :macos

  pkg "Install Sitala.pkg"

  uninstall pkgutil: [
              "de.decomposer.Sitala.aax",
              "de.decomposer.Sitala.app",
              "de.decomposer.Sitala.au",
              "de.decomposer.Sitala.kits",
              "de.decomposer.Sitala.vst",
              "de.decomposer.Sitala.vst3",
            ],
            rmdir:   "/Library/Application Support/Sitala"

  zap trash: [
    "~/Library/Application Support/Sitala",
    "~/Library/Caches/de.decomposer.Sitala",
    "~/Library/Preferences/de.decomposer.Sitala.plist",
    "~/Library/Preferences/Sitala.settings",
    "~/Library/Preferences/SitalaStandalone.settings",
    "~/Library/Saved Application State/de.decomposer.Sitala.savedState",
  ]
end
