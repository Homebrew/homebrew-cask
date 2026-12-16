cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.82"
  sha256 arm:          "6a2375075ac27d50df2d265d092a03e818d106b4093acef4d0e4ceb58d2cfc22",
         intel:        "8e0c5d625110bd5123b5b68ee0094805abe26534c8327245fe7a91623bb63fa6",
         arm64_linux:  "79dd05d6beb3198ec7e981ec626e6e1e9e2cdd3b33c9af2cf89ba387f099ef53",
         x86_64_linux: "fe28761b8ecb10f2325a9b445dc9f589f3e265d4e15f3e932dc059c9df5b39a0"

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
