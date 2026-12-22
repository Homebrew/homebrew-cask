cask "paradev" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.0.23"
  sha256 arm:          "c6b3e28c62e8bc3cebcbd487b029fcac90b772147c23c703bdbe9b3af5a5aa31",
         intel:        "87c52de39a71caf3b739755297183419c49d09a504c8e44f1297af34bf4a615f",
         x86_64_linux: "4ca070fad4ee43a99f0a5e5d6a400d7ce352fc278dc368c19a80d02804dc2e02"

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
