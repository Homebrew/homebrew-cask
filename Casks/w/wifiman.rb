cask "wifiman" do
  arch arm: "arm64", intel: "amd64"

  version "1.3.3"
  sha256 arm:   "4ad10e9a3630fc76b63f74329cb17dd0f07ccf7485824e263abef2e3bb4e9875",
         intel: "3a2d5e5834584405b54afaf574eca6763c8b7842f54ed588fa2bd16b26bf1024"

  url "https://desktop.wifiman.com/wifiman-desktop-#{version}-#{arch}.pkg"
  name "WiFiman Desktop"
  desc "Network monitoring and troubleshooting tool"
  homepage "https://wifiman.com/"

  livecheck do
    url "https://community.svc.ui.com/", post_json: {
      query: "query { releases(tags: [\"wifiman\"]) { items { title version } } }",
    }
    strategy :json do |json|
      json.dig("data", "releases", "items")&.map do |item|
        next unless item["title"]&.include?("Desktop")

        item["version"]
      end
    end
  end

  depends_on :macos

  pkg "wifiman-desktop-#{version}-#{arch}.pkg"

  uninstall launchctl: "wifiman-desktop",
            pkgutil:   [
              "ui.wifiman.com",
              "ui.wifiman.network.helper.WiFimanNetworkHelper",
              "ui.wifiman.service",
            ],
            delete:    "/Applications/WiFiman Desktop.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ui.wifiman-desktop.sfl*",
    "~/Library/Application Support/wifiman-desktop",
    "~/Library/Logs/wifiman-desktop",
    "~/Library/Preferences/ui.wifiman-desktop.plist",
    "~/Library/Saved Application State/ui.wifiman-desktop.savedState",
  ]
end
