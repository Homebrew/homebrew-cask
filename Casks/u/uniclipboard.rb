cask "uniclipboard" do
  arch arm: "arm64", intel: "amd64"

  version "2.6.0,7"
  sha256 arm:   "b16bcb3a51b4421ba2932570ce40dc2b93678015fc63610eb4e950cf8462099b",
         intel: "573dee7bf549cf08f4141ce2e37cdb15a5350805a8e99a047df96152642b6a5c"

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
