cask "workflowy" do
  url_end = on_system_conditional macos: ".zip", linux: "-x86_64.AppImage"

  version "4.3.2612241227"
  sha256 arm:          "f3c4165def7eed2cd0f0cec7b0015a9331524f511eab0cda174d7c75d1cc0753",
         intel:        "f3c4165def7eed2cd0f0cec7b0015a9331524f511eab0cda174d7c75d1cc0753",
         x86_64_linux: "0e6620657a3b57a36c45a22788879e2e9cb0ae84bebac5e2329a10ba59d224c1"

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
