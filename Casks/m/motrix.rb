cask "motrix" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.7.2"
  sha256 arm:          "b3231e0540dd23928fa2c58e4e8df20ff34eaa28aefc39ad38b55ec9603c99cc",
         intel:        "408b841780d210f0d829ef8c3c06291572d6e21f0ce5dc31ac2c0562d71fd1a4",
         arm64_linux:  "75bb9b86514a26754873cadc6382fb2f6cef2ddb19e103ce9b899d6e3a0cfde7",
         x86_64_linux: "ff619d93d984043438fc4f657e28c2fe4fba0f62572bbb97eb89a177a4a3d802"

  on_macos do
    depends_on macos: :ventura

    app "Motrix.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.motrix.native.sfl*",
      "~/Library/Application Support/Motrix",
      "~/Library/Caches/app.motrix.native",
      "~/Library/Logs/Motrix",
      "~/Library/Preferences/app.motrix.native.plist",
      "~/Library/Saved Application State/app.motrix.native.savedState",
    ]
  end
  on_linux do
    app_image "Motrix-#{version}-#{arch}.AppImage", target: "Motrix.AppImage"

    zap trash: "~/.config/Motrix"
  end

  url "https://github.com/agalwood/Motrix/releases/download/v#{version}/Motrix-#{version}-#{arch}.#{os}"
  name "Motrix"
  desc "Open-source download manager"
  homepage "https://motrix.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "motrix@beta"
end
