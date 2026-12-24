cask "uniclipboard" do
  arch arm: "arm64", intel: "amd64"

  version "2.7.0,9"
  sha256 arm:   "f9d54ab2162593177cf21ab518156db98710161e1faf718fea271b4bb3ec3c13",
         intel: "d212119cc4343b4d34dfe63037ab04fc36c53c76539bf51710e1dd7f5cb00b3a"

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
