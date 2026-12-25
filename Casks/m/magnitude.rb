cask "magnitude" do
  arch arm: "arm64", intel: "x64"

  version "0.3.52"
  sha256 arm:   "2fea764b3292de146a4282bda7d594730a4810c851556c86ab6f7a41c58819a3",
         intel: "febbe9618832782ebfe97ffad6f44aff2b367861199bb020c6f287315faff7a4"

  url "https://github.com/magnitudedev/magnitude/releases/download/%40magnitudedev%2Fcli%40#{version}/magnitude-desktop-darwin-#{arch}.dmg"
  name "Magnitude"
  desc "AI inference engine"
  homepage "https://magnitude.dev/"

  livecheck do
    url :url
    regex(%r{^@magnitudedev/cli@v?(\d+(?:\.\d+)+)$}i)
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Magnitude.app"
  binary "#{appdir}/Magnitude.app/Contents/Resources/magnitude"

  uninstall quit: "dev.magnitude.desktop"

  zap trash: [
    "~/.magnitude",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.magnitude.desktop.sfl*",
    "~/Library/Application Support/Magnitude",
    "~/Library/Caches/dev.magnitude.desktop",
    "~/Library/Preferences/dev.magnitude.desktop.plist",
    "~/Library/Saved Application State/dev.magnitude.desktop.savedState",
  ]
end
