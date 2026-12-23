cask "ubar" do
  version "5.0.6"
  sha256 "05ac77e19ad48cd11b7d4d88f1222113a053a80a84b21b309d6588e70d249d82"

  url "https://data.brawersoftware.com/downloads/ubar/ubar#{version.no_dots}.zip"
  name "uBar"
  desc "Dock replacement and taskbar"
  homepage "https://ubarapp.com/"

  livecheck do
    url "https://brawersoftware.com/appcasts/feeds/ubar/ubar#{version.major}.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :tahoe

  app "uBar.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ca.brawer.ubar.sfl*",
    "~/Library/Application Support/uBar",
    "~/Library/Caches/ca.brawer.uBar",
    "~/Library/HTTPStorages/ca.brawer.uBar",
    "~/Library/Preferences/ca.brawer.uBar.plist",
    "~/Library/WebKit/ca.brawer.uBar",
  ]
end
