cask "fanny" do
  version "26.2.0"
  sha256 "3cace82528d152d45a3894d9ac8b20864c5fa8cf645213acff389eed0173492d"

  url "https://github.com/DanielStormApps/Fanny/releases/download/#{version}/Fanny_#{version.dots_to_hyphens}.zip"
  name "Fanny"
  desc "Monitor fan speeds and CPU and GPU temperatures"
  homepage "https://fannywidget.com/"

  depends_on macos: :golden_gate

  app "Fanny.app"

  zap trash: [
    "~/Library/Application Scripts/com.fannywidget.today-extension",
    "~/Library/Application Scripts/com.fannywidget.widget",
    "~/Library/Application Scripts/E5BK5K7RRN.com.fannywidget",
    "~/Library/Application Support/com.fannywidget",
    "~/Library/Caches/com.fannywidget",
    "~/Library/Containers/com.fannywidget.today-extension",
    "~/Library/Containers/com.fannywidget.widget",
    "~/Library/Group Containers/E5BK5K7RRN.com.fannywidget",
    "~/Library/Group Containers/fanny-shared-defaults",
    "~/Library/HTTPStorages/com.fannywidget",
    "~/Library/Logs/Fanny",
    "~/Library/Preferences/com.fannywidget.plist",
  ]
end
