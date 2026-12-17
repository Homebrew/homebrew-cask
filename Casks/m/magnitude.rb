cask "magnitude" do
  arch arm: "arm64", intel: "x64"

  version "0.3.37"
  sha256 arm:   "4c492015c63479ca08be1b0b4acb3b02e353976ea367e59fafa10691b84a97ac",
         intel: "06b50019be991892763afc4d56243422509760d19602ef067f1170a821c0b55d"

  url "https://github.com/magnitudedev/magnitude/releases/download/%40magnitudedev%2Fcli%40#{version}/magnitude-desktop-darwin-#{arch}.dmg"
  name "Magnitude"
  desc "Open-source local AI inference engine"
  homepage "https://magnitude.dev/"

  livecheck do
    url :url
    regex(%r{^@magnitudedev/cli@v?(\d+(?:\.\d+)+)$}i)
    strategy :github_latest
  end

  no_autobump! because: :bumped_by_upstream

  auto_updates true
  depends_on macos: :sequoia

  app "Magnitude.app"
  binary "#{appdir}/Magnitude.app/Contents/Resources/magnitude"

  uninstall quit: "dev.magnitude.desktop"

  zap trash: [
    "~/.magnitude",
    "~/Library/Application Support/Magnitude",
    "~/Library/Caches/dev.magnitude.desktop",
    "~/Library/Preferences/dev.magnitude.desktop.plist",
    "~/Library/Saved Application State/dev.magnitude.desktop.savedState",
  ]
end
