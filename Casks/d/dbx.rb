cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.79"
  sha256 arm:          "3b504149006446543a9b0e2742c5c7dfca0938164b6aeabaaf5c6f019cd9e255",
         intel:        "24d4cc6ed47d4a1b418a39aff392c3af3f2d93b011eb0d945e523f6097acf749",
         arm64_linux:  "6c7976bae6519a53d28e1e3a56eed9c44526dc35af01ce65f9ce4ed709070eb7",
         x86_64_linux: "40df955b7d1dd66ebe57c4769b06c88bac6d02e015b4593ede587f54ad7f453d"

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
