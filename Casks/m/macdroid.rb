cask "macdroid" do
  version "2.11"
  sha256 :no_check

  url "https://cdn.electronic.us/products/macdroid/mac/download/macdroid.dmg"
  name "MacDroid"
  desc "Connect to your Android devices"
  homepage "https://www.macdroid.app/"

  livecheck do
    url "https://cdn.electronic.us/products/macdroid/mac/update/settings.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "MacDroid.app"

  uninstall quit:   "us.electronic.macdroid",
            signal: ["TERM", "us.electronic.macdroid"]

  zap trash: [
    "~/Library/Application Scripts/us.electronic.macdroid.AFTFinderSync",
    "~/Library/Application Scripts/us.electronic.macdroid.mountprovider",
    "~/Library/Application Scripts/XS85JU6YZ3.us.electronic.macdroid",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/us.electronic.macdroid.sfl*",
    "~/Library/Application Support/FileProvider/us.electronic.macdroid.mountprovider",
    "~/Library/Application Support/MacDroid",
    "~/Library/Application Support/us.electronic.macdroid",
    "~/Library/Caches/us.electronic.macdroid",
    "~/Library/Containers/us.electronic.macdroid.AFTFinderSync",
    "~/Library/Containers/us.electronic.macdroid.mountprovider",
    "~/Library/Group Containers/XS85JU6YZ3.us.electronic.macdroid",
    "~/Library/HTTPStorages/us.electronic.macdroid",
    "~/Library/HTTPStorages/us.electronic.macdroid.binarycookies",
    "~/Library/Logs/MacDroid.log",
    "~/Library/Preferences/us.electronic.macdroid.plist",
    "~/Library/WebKit/us.electronic.macdroid",
  ]
end
