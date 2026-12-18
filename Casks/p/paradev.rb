cask "paradev" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.0.20"
  sha256 arm:          "7dc32d390d6c64a9894ba2864db4c2b717a4568d16803b223539296fc791f731",
         intel:        "085b4c83f7dd4395b6770b7418ca34111e924455e5809b82a5b89b55a99e2c2f",
         x86_64_linux: "d46314c89aaaa08ae9f90b4808f3cb33386e4d41322c69ef8b3c1292b63b72e7"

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
