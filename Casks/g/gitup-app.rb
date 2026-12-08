cask "gitup-app" do
  version "1.6.0"
  sha256 "1cec2949a1944d97cfc6aef6b5b5996f2fd3d0ffda556da1b6c8989f629bff22"

  url "https://github.com/git-up/GitUp/releases/download/v#{version}/GitUp.zip"
  name "GitUp"
  desc "Git interface focused on visual interaction"
  homepage "https://gitup.co/"

  livecheck do
    url "https://raw.githubusercontent.com/git-up/GitUp/master/appcasts/stable/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "GitUp.app"
  binary "#{appdir}/GitUp.app/Contents/SharedSupport/gitup"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/co.gitup.mac.sfl*",
    "~/Library/Caches/co.gitup.mac",
    "~/Library/HTTPStorages/co.gitup.mac",
    "~/Library/Preferences/co.gitup.mac.plist",
  ]
end
