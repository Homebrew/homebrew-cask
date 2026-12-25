cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.85"
  sha256 arm:          "aeeb5b25333998295ceb42bc59661443137bfa64d5e4b8d09d0a9e8c3c0ddcba",
         intel:        "30d6a29dc7bbf9f08022ffc0c8949d3792b42b355e58c82345b34435bb161a84",
         arm64_linux:  "a72a75e330e8c1d48bb15b35ab2ba0d963758a529aec877b158e190da22f80e5",
         x86_64_linux: "e1b90b596db8eadf583d27a8795d42af68ad67cc06a306121b6f8a62671e08b3"

  on_macos do
    auto_updates true

    app "DBX.app"

    zap trash: [
      "~/Library/Application Support/com.dbx.app",
      "~/Library/Caches/com.dbx.app",
      "~/Library/Logs/com.dbx.app",
      "~/Library/Preferences/com.dbx.app.plist",
      "~/Library/WebKit/com.dbx.app",
    ]
  end
  on_linux do
    app_image "DBX_#{version}_#{arch}.AppImage", target: "DBX.AppImage"

    zap trash: [
      "~/.cache/com.dbx.app",
      "~/.local/share/applications/dbx-handler.desktop",
      "~/.local/share/com.dbx.app",
    ]
  end

  url "https://github.com/t8y2/dbx/releases/download/v#{version}/DBX_#{version}_#{arch}.#{os}"
  name "DBX"
  desc "Database management tool"
  homepage "https://dbxio.com/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
