cask "dbgate" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "mac_universal", linux: "linux_#{arch}"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "7.4.0"
  sha256 arm:          "ad9ebbc808ac102b0e9bed61328406281c28facbc2a7d80836397ee8e5cd7945",
         intel:        "ad9ebbc808ac102b0e9bed61328406281c28facbc2a7d80836397ee8e5cd7945",
         arm64_linux:  "3c50899887c7ec5611cf5cac38ae93063c95d11536cf8092d8f96fea7ee0a2d8",
         x86_64_linux: "880daac1feb12d42cf5b149c5c66a5f3b2e26c876154c0b4ae5870c10d9947c4"

  on_macos do
    depends_on macos: :ventura

    app "DbGate.app"

    zap trash: [
          "~/dbgate-data",
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.dbgate.sfl*",
          "~/Library/Application Support/dbgate",
          "~/Library/Logs/dbgate",
          "~/Library/Preferences/org.dbgate.plist",
          "~/Library/Saved Application State/org.dbgate.savedState",
        ],
        rmdir: "~/.dbgate"
  end
  on_linux do
    app_image "dbgate-#{version}-linux_#{arch}.AppImage", target: "DbGate.AppImage"

    zap trash: [
          "~/.config/DbGate",
          "~/.config/dbgate",
          "~/dbgate-data",
        ],
        rmdir: "~/.dbgate"
  end

  url "https://github.com/dbgate/dbgate/releases/download/v#{version}/dbgate-#{version}-#{os}.#{url_end}"
  name "DbGate"
  desc "Database manager for MySQL, PostgreSQL, SQL Server, MongoDB, SQLite and others"
  homepage "https://dbgate.org/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
