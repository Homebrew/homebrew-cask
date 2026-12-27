cask "uniclipboard" do
  arch arm: "arm64", intel: "amd64"

  version "2.8.1,1"
  sha256 arm:   "e2a7c8e38077f97a22e8007e310932ef209db53ebec5f441c8d3ee77dced9c04",
         intel: "7a0c9bde4398af162814af1c57d60d9a83292b6545bafd489280eb3b220664fe"

  url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv#{version.csv.first}-build.#{version.csv.second}/uniclipboard-#{version.csv.first}-build.#{version.csv.second}-darwin-#{arch}.dmg"
  name "UniClipboard"
  desc "Cross-device clipboard syncing tool"
  homepage "https://www.uniclipboard.app/"

  livecheck do
    url "https://release.uniclipboard.app/v1/desktop/stable.json"
    strategy :json do |json|
      version = json.dig("identity", "version")
      build = json.dig("identity", "buildNumber")
      next if version.blank? || build.blank?

      "#{version},#{build}"
    end
  end

  depends_on macos: :ventura

  app "UniClipboard.app"

  zap trash: [
    "~/Library/Application Support/app.uniclipboard.desktop",
    "~/Library/Application Support/app.uniclipboard.desktop-upgrade-backups",
    "~/Library/Caches/app.uniclipboard.desktop",
    "~/Library/Logs/app.uniclipboard.desktop",
    "~/Library/Preferences/app.uniclipboard.desktop.plist",
    "~/Library/WebKit/app.uniclipboard.desktop",
    "~/Library/WebKit/app.uniclipboard.desktop.ui",
  ]
end
