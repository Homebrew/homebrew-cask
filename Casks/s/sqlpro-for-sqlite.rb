cask "sqlpro-for-sqlite" do
  version "2026.331"
  sha256 "639dd5952abc53991f7a7a2184260a4e429b6358f06df4eac8aa67987e6ab51c"

  url "https://d3fwkemdw8spx3.cloudfront.net/sqlite/SQLProSQLite.#{version}.dmg"
  name "SQLPro for SQLite"
  desc "SQLite editor"
  homepage "https://www.sqlitepro.com/"

  livecheck do
    url "https://www.sqlitepro.com/download.php"
    strategy :header_match
  end

  depends_on macos: :sonoma

  app "SQLPro for SQLite.app"

  zap trash: [
    "~/Library/Application Scripts/com.hankinsoft.osx.sqliteprofessional",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hankinsoft.osx.sqliteprofessional.sfl*",
    "~/Library/Containers/com.hankinsoft.osx.sqliteprofessional",
  ]
end
