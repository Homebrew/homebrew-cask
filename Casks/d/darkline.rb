cask "darkline" do
  version "1.5.2"
  sha256 "2c1fcf1a53078051a05eafe80dfa828b43483e31dfd4bb1343e1dd0d1182061f"

  url "https://github.com/anomalyco/darkline/releases/download/v#{version}/Darkline-#{version}-macos-universal.dmg"
  name "Darkline"
  desc "PDF reader and editor"
  homepage "https://anoma.ly/darkline/"

  livecheck do
    url "https://anoma.ly/release/darkline/desktop/stable.json"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Darkline.app"

  uninstall quit: "anomaly.darkline"

  zap trash: [
    "#{appdir}/.Darkline-update-*",
    "~/Library/Application Support/anomaly.darkline",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/anomaly.darkline.sfl*",
    "~/Library/Caches/anomaly.darkline",
    "~/Library/Logs/anomaly.darkline",
  ]
end
