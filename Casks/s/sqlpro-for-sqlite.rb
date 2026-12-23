cask "sqlpro-for-sqlite" do
  version "2026.337"
  sha256 "fbcbca3e4809fd80fc8f5a0ec27f88ec698cc28cd22b6e075ecf246effc9819a"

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
