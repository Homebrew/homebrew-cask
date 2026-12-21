cask "workflowy" do
  url_end = on_system_conditional macos: ".zip", linux: "-x86_64.AppImage"

  version "4.3.2612201844"
  sha256 arm:          "607fdeee4bd78f4690ef216a1ee71975e3651fdaec36a19e5d2aec9d67def076",
         intel:        "607fdeee4bd78f4690ef216a1ee71975e3651fdaec36a19e5d2aec9d67def076",
         x86_64_linux: "e70a110cfacb777cefba176b89ac4c3226aa224ce82a54beaedb2b151ac60ad8"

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
