cask "ganttproject" do
  arch arm: "silicon", intel: "intel"

  version "3.4.3400"
  sha256 arm:   "13d10432d2bfcdaf75e9639029a30eb9266d5e2a233f2bf2f805952dec48cd1a",
         intel: "aeb3542f8df92719ebc87c70ac2296e8d178ae87ad571b8a9364ef62320fb9e9"

  url "https://github.com/bardsoftware/ganttproject/releases/download/ganttproject-#{version}/ganttproject-#{version}-#{arch}.dmg"
  name "GanttProject"
  desc "Gantt chart and project management application"
  homepage "https://www.ganttproject.biz/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "GanttProject.app"

  zap trash: [
    "~/.ganttproject",
    "~/.ganttproject.d",
    "~/Library/Caches/GanttProject",
    "~/Library/Preferences/com.bardsoftware.ganttproject.plist",
  ]
end
