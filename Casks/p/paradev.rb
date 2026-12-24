cask "paradev" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.0.24"
  sha256 arm:          "884db76e431ba06c9c70f4393e986f78dc79cd97567509b2f149e522dec62aa2",
         intel:        "e5b854984b61345880e928c86988e633b7fcc0f4f310d9f96b5d1a9617183cd6",
         x86_64_linux: "3f90587b8af54650a81192b2ad556ee446926f6446d0901285755dbed0492075"

  on_macos do
    depends_on macos: :ventura

    app "Paradev.app"

    uninstall quit: "com.superset.desktop"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.superset.desktop.sfl*",
          "~/Library/Application Support/Paradev",
          "~/Library/Application Support/Superset",
          "~/Library/Caches/com.superset.desktop",
          "~/Library/HTTPStorages/com.superset.desktop",
          "~/Library/Logs/Paradev",
          "~/Library/Logs/Superset",
          "~/Library/Preferences/com.superset.desktop.plist",
          "~/Library/Saved Application State/com.superset.desktop.savedState",
        ],
        rmdir: [
          "~/.paradev",
          "~/.superset",
        ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Paradev-x86_64.AppImage", target: "Paradev.AppImage"

    zap trash: [
          "~/.cache/@supersetdesktop-updater",
          "~/.config/Paradev",
          "~/.config/Superset",
        ],
        rmdir: [
          "~/.paradev",
          "~/.superset",
        ]
  end

  url "https://github.com/ParadevAI/Paradev/releases/download/desktop-v#{version}/Paradev-#{arch}.#{os}"
  name "Paradev"
  name "Superset"
  desc "Workspace for running coding agents in parallel"
  homepage "https://paradev.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
