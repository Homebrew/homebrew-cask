cask "sqlpro-for-mysql" do
  version "2026.337"
  sha256 "82386f59ef9e41a84f4ed2d6336b9b86c2e120d06a3668031dfa6c10712d4b0e"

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
