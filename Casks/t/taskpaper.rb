cask "taskpaper" do
  version "3.10,488"
  sha256 "57531b499a9b4d68fdc9de38598db8c9dbf563e945e24e7a5fc27540bbba469e"

  url "https://www.hogbaysoftware.com/taskpaper/releases/#{version.csv.second}.dmg"
  name "TaskPaper"
  desc "App to make lists and help with organisation"
  homepage "https://www.hogbaysoftware.com/taskpaper/"

  livecheck do
    url "https://www.hogbaysoftware.com/taskpaper/releases/index.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "TaskPaper.app"

  zap trash: [
    "~/Library/Application Scripts/com.hogbaysoftware.TaskPaper#{version.major}.direct",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.hogbaysoftware.taskpaper##{version.major}.direct.sfl*",
    "~/Library/Application Support/com.hogbaysoftware.TaskPaper#{version.major}.direct",
    "~/Library/Application Support/TaskPaper",
    "~/Library/Caches/com.hogbaysoftware.TaskPaper#{version.major}.direct",
    "~/Library/HTTPStorages/com.hogbaysoftware.TaskPaper#{version.major}*",
    "~/Library/Preferences/com.hogbaysoftware.TaskPaper#{version.major}.direct.plist",
    "~/Library/Saved Application State/com.hogbaysoftware.TaskPaper#{version.major}.direct.savedState",
  ]
end
