cask "workflowy" do
  url_end = on_system_conditional macos: ".zip", linux: "-x86_64.AppImage"

  version "4.3.2612291407"
  sha256 arm:          "d87ae864f96405a9054021206fb2db4b0cea73d6f0c611ff22f442723bc1e0f7",
         intel:        "d87ae864f96405a9054021206fb2db4b0cea73d6f0c611ff22f442723bc1e0f7",
         x86_64_linux: "1e2d94991e366465224f9a414ca1c6e9bc503279fe29646b3e6df49686a56b6a"

  on_macos do
    depends_on macos: :monterey

    app "WorkFlowy.app"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.workflowy.desktop.sfl*",
          "~/Library/Application Support/WorkFlowy",
          "~/Library/Logs/WorkFlowy",
          "~/Library/Preferences/com.workflowy.desktop.plist",
          "~/Library/Saved Application State/com.workflowy.desktop.savedState",
        ],
        rmdir: "~/.workflowy"
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "WorkFlowy-x86_64.AppImage", target: "WorkFlowy.AppImage"

    zap trash: [
      "~/.cache/workflowy-updater",
      "~/.config/WorkFlowy",
    ]
  end

  url "https://github.com/workflowy/desktop/releases/download/v#{version}/WorkFlowy#{url_end}"
  name "WorkFlowy"
  desc "Notetaking tool"
  homepage "https://workflowy.com/download/", browsed: "2026-12-21"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
