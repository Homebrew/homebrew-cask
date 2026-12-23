cask "gotemail" do
  version "1.7.3"
  sha256 "ab2288dfe7b7eff4b16703eac97bb414cbc921bc98ebd7183ed14ded0ca000f2"

  url "https://gotemail.net/download/GotEmail-#{version}.dmg"
  name "GotEmail"
  desc "Email client with a smart inbox, calendar and private AI"
  homepage "https://gotemail.net/"

  livecheck do
    url "https://gotemail.net/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "GotEmail.app"
  binary "#{appdir}/GotEmail.app/Contents/MacOS/GotEmail", target: "gotemail"

  zap trash: [
    "~/Library/Application Scripts/com.voprex.gotemail.share",
    "~/Library/Application Scripts/com.voprex.gotemail.widgets",
    "~/Library/Application Scripts/RQBC2CSG5T.com.voprex.gotemail",
    "~/Library/Application Support/com.voprex.gotemail",
    "~/Library/Caches/com.voprex.gotemail",
    "~/Library/Containers/com.voprex.gotemail.share",
    "~/Library/Containers/com.voprex.gotemail.widgets",
    "~/Library/Group Containers/RQBC2CSG5T.com.voprex.gotemail",
    "~/Library/HTTPStorages/com.voprex.gotemail",
    "~/Library/HTTPStorages/com.voprex.gotemail.binarycookies",
    "~/Library/Preferences/com.voprex.gotemail.plist",
    "~/Library/WebKit/com.voprex.gotemail",
  ]
end
