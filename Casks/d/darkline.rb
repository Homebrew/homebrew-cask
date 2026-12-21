cask "darkline" do
  version "1.3.1"
  sha256 "b58fe0efbf02f367d48c5d0e52ea0576ad10a56a90d78ead458200dc3e9727ed"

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
