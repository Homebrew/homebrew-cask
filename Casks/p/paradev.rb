cask "paradev" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.0.21"
  sha256 arm:          "01e05c71b73183a33d97c93eacbe6b797a64fbf648122ae9ac4ba438313a17f9",
         intel:        "a8c136be92fec431c41fe836513c94a0637d7b4599cee00311ae395b53249703",
         x86_64_linux: "6628a62617859cd9d229cb3cd99b1b92fdff9cc429141938fd19bd3fa3692953"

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
