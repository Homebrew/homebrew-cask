cask "darkline" do
  version "1.7.5"
  sha256 "70e6923e754b3e0c82f74da5c9f08cd5962cfead4852f94b064dbec76f5807a4"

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
