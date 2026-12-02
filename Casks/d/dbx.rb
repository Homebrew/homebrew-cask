cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.77"
  sha256 arm:          "eb579723ab27ec4a254f2660a10d156f1fd30fdb2070c9260347fa0b918f3373",
         intel:        "641c4be8f825ce7030d900ee4b19db5326596243a0e7232ec9f0c548de7f9b9c",
         arm64_linux:  "52c3f241f6eb56d14f0ca9f1477ca0e698f3bad5ebdc685c111318eef17d9065",
         x86_64_linux: "6b9d82108482d7872011a19a7d4b11e7e05706ba425cd982397b488cb3974781"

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
