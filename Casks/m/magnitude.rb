cask "magnitude" do
  arch arm: "arm64", intel: "x64"

  version "0.3.58"
  sha256 arm:   "6cf9b85641f957fef5fa1dd2d1ad64d28db8ae501b69a4ab0043d7e8dc34f442",
         intel: "9f718e885c4a07345798a8d98bbd1225698d2dca2bc5037bbe469196ca7ad5b8"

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
