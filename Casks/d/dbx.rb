cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.86"
  sha256 arm:          "a57cfe555b26a650222809eae7a6cc7e121477b862edd1d2333517c50c8d0b2d",
         intel:        "c1ac3db1973024c5db5537480acc583165952b13a7c4004ef1c9a49ef8b4c8ec",
         arm64_linux:  "c865b28e3645834ec5e72dc90532cdbb211869b363d85ad5bf1cdd279b3e83fd",
         x86_64_linux: "b6e43e1b2edb84e14b1c1898cde2a1a2e9c66fb1780d42fabb660406326e98e0"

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
