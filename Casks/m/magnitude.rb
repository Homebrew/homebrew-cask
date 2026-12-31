cask "magnitude" do
  arch arm: "arm64", intel: "x64"

  version "0.3.60"
  sha256 arm:   "9dfbbe548416e5b42f69d29a5fc7fd3c1638bd2c2ee05b9ccb7cb904824991bf",
         intel: "791059b843331661324319ddb56565c557f64a2913f17dcf6eabef929e9fbfd3"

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
