cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.84"
  sha256 arm:          "1c9242b0a2c9f98c34933b1c57216f9efb44a56c5da5e0424f564b0c1774ff62",
         intel:        "847f8553d2b2a548d4e5fd5935800a39100cab5a9c8fcafbdff8d3d8d525e3f3",
         arm64_linux:  "2296caefda981f29e33146c0df4dadae4c00e987255d898d39ddb320fdfed248",
         x86_64_linux: "5d279329ed3a8637fb091d098e6099706b06dfe8adec39f318a7ce1bfb413842"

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
