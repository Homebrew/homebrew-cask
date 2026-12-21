cask "dbcode" do
  version "1.41.0"
  sha256 "29fd6bbe5140e42fa3c02263a6e751bbec04d52f4d4608c7d2167074615314c8"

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
