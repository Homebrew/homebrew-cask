cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.81"
  sha256 arm:          "776672bd934986cce76a518def27430cce2ddde72f632d2f7268e27e4d7723fb",
         intel:        "4dd83b541be6b25943e24cfac2dfeeeb6dc175d9becc848d70949234a6e74250",
         arm64_linux:  "e332d3dd1710165fff38a6f6d89c69823ba6a1a556b43a2fbc988ad1094238db",
         x86_64_linux: "996cf4853270acc3ec21fa72b82be5b597fae3ccc85ee55902d4a226e03b85bf"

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
