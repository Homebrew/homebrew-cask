cask "mtmr" do
  version "0.29.1"
  sha256 "99186cef98284fbb01ce44fa4ee34db83b9acca83d6318a3056e5a278512ab46"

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
    "~/Library/Caches/Toxblh.MTMR",
    "~/Library/HTTPStorages/Toxblh.MTMR",
    "~/Library/Preferences/Toxblh.MTMR.plist",
  ]
end
