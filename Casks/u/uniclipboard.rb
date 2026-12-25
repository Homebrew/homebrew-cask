cask "uniclipboard" do
  arch arm: "arm64", intel: "amd64"

  version "2.8.0,5"
  sha256 arm:   "ee57974d6ede69ec32529fe0801aaa0a10c4c02594e678e930fda3d0c31aebc1",
         intel: "4eaade60e89410af61118b27c829c55ad0bcd895610192509d18ad9a2dd0e5af"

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
