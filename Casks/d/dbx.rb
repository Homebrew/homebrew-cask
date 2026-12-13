cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.80"
  sha256 arm:          "78e375b87833558ae09e4e62683514545fd35251e9393a225173b2dfc8b7adcb",
         intel:        "3904b71effd4f748a315fbd5be593b31b4d07f8e0c1f4beaed2a113784bdd8d3",
         arm64_linux:  "f298481743667c13e5b267bdd2b71f807789854625e6a538aa0d3478ecc54e8f",
         x86_64_linux: "fe7d3d985ee5c92071ea053de16d01a97cc5aaa839a54fab54e7cd24e1657312"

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
