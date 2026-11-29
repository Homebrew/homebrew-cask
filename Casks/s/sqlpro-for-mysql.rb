cask "sqlpro-for-mysql" do
  version "2026.331"
  sha256 "dd012a7506aa358955fd64642394bc7c26e866c5f50399396163a850152d33b1"

  url "https://d3fwkemdw8spx3.cloudfront.net/mysql/SQLProMySQL.#{version}.dmg"
  name "SQLPro for MySQL"
  desc "MySQL & MariaDB database client"
  homepage "https://www.mysqlui.com/"

  livecheck do
    url "https://www.mysqlui.com/download.php"
    strategy :header_match
  end

  depends_on macos: :sonoma

  app "SQLPro for MySQL.app"

  zap trash: [
    "~/Library/Application Scripts/com.hankinsoft.osx.mysql",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hankinsoft.osx.mysql.sfl*",
    "~/Library/Containers/com.hankinsoft.osx.mysql",
  ]
end
