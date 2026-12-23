cask "dbcode" do
  version "1.41.1"
  sha256 "6ae46493a29cc1696ff5b23521abf9a7a28ae0f750d95df14ecdc26a793f1458"

  url "https://github.com/dbcodeio/public/releases/download/v#{version}/DBCode-#{version}-arm64.dmg"
  name "DBCode"
  desc "Database client for SQL and NoSQL databases"
  homepage "https://dbcode.io/"

  livecheck do
    url "https://dbcode.io/app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "DBCode.app"

  zap trash: [
        "~/.dbcode/app/",
        "~/.dbcode/secrets.json",
        "~/.dbcode/settings.json",
        "~/Library/Application Support/io.dbcode.desktop",
        "~/Library/Caches/io.dbcode.desktop",
        "~/Library/Logs/DBCode",
        "~/Library/Preferences/io.dbcode.desktop.plist",
        "~/Library/WebKit/io.dbcode.desktop",
      ],
      rmdir: "~/.dbcode"
end
