cask "quicken" do
  version "9.4.0,904.62943.100"
  sha256 "f41d506005a12af865cf3f295f7afdbd1de08482595838211ec3d1ad679c192d"

  url "https://download.quicken.com/mac/Quicken/001/Release/031A96D9-EFE6-4520-8B6A-7F465DDAA3E4/Quicken-#{version.csv.second}/Quicken-#{version.csv.second}.zip"
  name "Quicken"
  desc "Personal finance manager"
  homepage "https://www.quicken.com/products/classic-premier-deluxe-mac/"

  livecheck do
    url "https://download.quicken.com/mac/Quicken/001/Release/031A96D9-EFE6-4520-8B6A-7F465DDAA3E4/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "Quicken.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.quicken.quicken.sfl*",
    "~/Library/Application Support/Quicken",
    "~/Library/Caches/com.quicken.Quicken",
    "~/Library/HTTPStorages/com.quicken.Quicken",
    "~/Library/Preferences/com.quicken.Quicken.plist",
  ]
end
