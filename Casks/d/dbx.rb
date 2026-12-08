cask "dbx" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "0.6.78"
  sha256 arm:          "636fee894c9682fe2e134669e1b01e4fdad4d1fe14fe6b7585e9a3309c26ca7d",
         intel:        "ede787683f747fa8f271405f8ed069d07076f34bef610dbccb2ddb6c57be0f4f",
         arm64_linux:  "257fca49b8a3fd68d2d066b54d83463fb43eb85ae878a04bbf09a5b9228b2614",
         x86_64_linux: "a0888de60e40579cb0974f8e2ae19d168d18ee8570dd55d1a2f80ae38bec78d1"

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
