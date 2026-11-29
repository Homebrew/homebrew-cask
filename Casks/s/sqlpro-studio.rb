cask "sqlpro-studio" do
  version "2026.331"
  sha256 "1aea34d8dbc2be8e25ea3501ff5876f46f95a55ece23e17b12b665d0f1456112"

  url "https://d3fwkemdw8spx3.cloudfront.net/studio/SQLProStudio.#{version}.dmg"
  name "SQLPro Studio"
  desc "Database management tool"
  homepage "https://www.sqlprostudio.com/"

  livecheck do
    url "https://www.sqlprostudio.com/download.php"
    strategy :header_match
  end

  depends_on macos: :sonoma

  app "SQLPro Studio.app"

  zap trash: [
    "~/Library/Application Scripts/com.hankinsoft.osx.sqlprostudio",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hankinsoft.osx.sqlprostudio.sfl*",
    "~/Library/Containers/com.hankinsoft.osx.sqlprostudio",
  ]
end
