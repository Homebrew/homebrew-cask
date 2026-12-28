cask "dbcode" do
  arch arm: on_system_conditional(macos: "arm64", linux: "aarch64"), intel: "x86_64"
  extension = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.41.2"
  sha256 arm:          "396ce9ededc84931d14dbd221e4055b03d90e3be2dcf802c237d46bbe8e2e032",
         arm64_linux:  "5fd02017c1acc4df227b52683f95c74f77d5fe3e09c9221e15a439fda07941c7",
         x86_64_linux: "3ff36d6c81ca75d3618ae7868813e576ea5e670b8fac63cad866584fbf1c562e"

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
