cask "wins" do
  version "4.1.1,62"
  sha256 "8e773629b9904000936dadb92297ba5f3c52119c7b9e2bfbe8fd5c544ba45f2a"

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
