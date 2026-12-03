cask "sqlpro-studio" do
  version "2026.337"
  sha256 "e2cb2ba1632ac60d9befb6046026ba28c21c11ae806dbdc3b27654c851d74bec"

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
