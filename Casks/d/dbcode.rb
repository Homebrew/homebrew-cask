cask "dbcode" do
  arch arm: on_system_conditional(macos: "arm64", linux: "aarch64"), intel: "x86_64"
  extension = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.41.1"
  sha256 arm:          "6ae46493a29cc1696ff5b23521abf9a7a28ae0f750d95df14ecdc26a793f1458",
         arm64_linux:  "1065b2d464f17d06228bbd72519ba4356a144002803fc2e7f906026245e0bf1a",
         x86_64_linux: "00c6a79fd5b72945a82fb9f2a2cdadaacf8c6d3eaa2b8cc5bd66b234041b2d4b"

  on_macos do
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
  on_linux do
    app_image "DBCode-#{version}-#{arch}.AppImage", target: "DBCode.AppImage"

    zap trash: [
          "~/.cache/io.dbcode.desktop",
          "~/.dbcode/app/",
          "~/.dbcode/logs",
          "~/.dbcode/secrets.json",
          "~/.dbcode/settings.json",
          "~/.local/share/io.dbcode.desktop",
        ],
        rmdir: "~/.dbcode"
  end

  url "https://github.com/dbcodeio/public/releases/download/v#{version}/DBCode-#{version}-#{arch}.#{extension}"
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
end
