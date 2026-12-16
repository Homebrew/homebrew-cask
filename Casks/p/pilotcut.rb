cask "pilotcut" do
  version "0.10.30,210"
  sha256 "32902131e214bc2af26631532e2ae71686852430334d9d4e7e42166e2495b492"

  url "https://downloads.pilotcut.com/mac-releases/PilotCut-#{version.csv.second}.zip"
  name "PilotCut"
  desc "Video editor"
  homepage "https://www.pilotcut.com/"

  livecheck do
    url "https://downloads.pilotcut.com/mac-releases/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "PilotCut.app"

  zap trash: [
    "~/Library/Application Scripts/com.pilotcut.PilotCut.PilotCutPreviewExtension",
    "~/Library/Application Scripts/com.pilotcut.PilotCut.PilotCutThumbnailExtension",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.pilotcut.pilotcut.sfl*",
    "~/Library/Application Support/com.pilotcut.PilotCut",
    "~/Library/Application Support/PilotCut",
    "~/Library/Application Support/pilotcut-video-editor",
    "~/Library/Caches/com.crashlytics.data/com.pilotcut.PilotCut",
    "~/Library/Caches/com.pilotcut.PilotCut",
    "~/Library/Caches/com.rockiestar.pilotcut",
    "~/Library/Containers/com.pilotcut.PilotCut.PilotCutPreviewExtension",
    "~/Library/Containers/com.pilotcut.PilotCut.PilotCutThumbnailExtension",
    "~/Library/HTTPStorages/com.pilotcut.PilotCut",
    "~/Library/HTTPStorages/com.pilotcut.PilotCut.binarycookies",
    "~/Library/Logs/PilotCut",
    "~/Library/Preferences/com.pilotcut.PilotCut.plist",
    "~/Library/WebKit/com.pilotcut.PilotCut",
  ]
end
