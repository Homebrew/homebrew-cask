cask "forecast" do
  version "0.9.7,142"
  sha256 "c95d34eb8e43580470fb2962ad2bbabf76aa93a7655ea175501368de5a4cd45d"

  url "https://d2uzvmey2c90kn.cloudfront.net/appcast_download/Forecast_#{version.csv.first}_#{version.csv.second}.zip"
  name "Forecast"
  desc "Podcast MP3 encoder with chapters"
  homepage "https://overcast.fm/forecast"

  livecheck do
    url "https://overcast.fm/appcast/Forecast.xml"
    strategy :sparkle
  end

  depends_on macos: :sonoma

  app "Forecast.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/fm.overcast.forecast-encoder.sfl*",
    "~/Library/Application Support/Forecast",
    "~/Library/Caches/fm.overcast.forecast-encoder",
    "~/Library/HTTPStorages/fm.overcast.forecast-encoder",
    "~/Library/Preferences/fm.overcast.forecast-encoder.plist",
    "~/Library/Saved Application State/fm.overcast.forecast-encoder.savedState",
    "~/Library/WebKit/fm.overcast.forecast-encoder",
  ]
end
