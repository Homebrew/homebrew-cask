cask "mtmr" do
  version "0.29"
  sha256 "b1256a21412234a33f141bd09711a0b1653306ffe09e78f425caaa14c6aa3bd2"

  url "https://github.com/Toxblh/MTMR/releases/download/v#{version}/MTMR.#{version}.dmg"
  name "My TouchBar. My rules"
  desc "TouchBar customization app"
  homepage "https://mtmr.app/"

  auto_updates true
  depends_on macos: :monterey

  app "MTMR.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/toxblh.mtmr.sfl*",
    "~/Library/Application Support/MTMR",
    "~/Library/HTTPStorages/Toxblh.MTMR",
    "~/Library/Preferences/Toxblh.MTMR.plist",
  ]
end
