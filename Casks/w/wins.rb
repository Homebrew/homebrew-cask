cask "wins" do
  version "4.1,61"
  sha256 "6788233ecbf6d1688e0702b14c3304b4ffe56c3e15ce9626b102574a82ce6f20"

  url "https://winswebsite.s3.us-east-005.backblazeb2.com/Wins-#{version.csv.first}.zip"
  name "Wins"
  desc "Window manager"
  homepage "https://wins.cool/"

  livecheck do
    url "https://wins.cool/update/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "Wins.app"

  uninstall launchctl: "cool.wins.WinsHelper"

  zap trash: [
    "~/Library/Application Scripts/cool.wins.WinsHelper",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/cool.wins.*.sfl*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/cools.wins.*.sfl*",
    "~/Library/Application Support/cools.wins.main",
    "~/Library/Application Support/Wins",
    "~/Library/Caches/cools.wins.main",
    "~/Library/Containers/cool.wins.WinsHelper",
    "~/Library/Containers/WinsHelper",
    "~/Library/HTTPStorages/cools.wins.main*",
    "~/Library/PreferencePanes/Wins.prefPane",
    "~/Library/Preferences/cools.wins.main.plist",
    "~/Library/WebKit/cools.wins.main",
  ]
end
