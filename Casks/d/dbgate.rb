cask "dbgate" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "mac_universal", linux: "linux_#{arch}"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "7.3.7"
  sha256 arm:          "fc12d8507ac7905a57784973615f116d61f9d959941085cde9459eec19679547",
         intel:        "fc12d8507ac7905a57784973615f116d61f9d959941085cde9459eec19679547",
         arm64_linux:  "edc376ac74a2b289593516d9d0cc81f8884668f10d7743f24f025ef9fb334d3d",
         x86_64_linux: "ff806488ab6df4f9daecba35bc098591a6f1b549a420d692bfa7e2888aca8eda"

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
