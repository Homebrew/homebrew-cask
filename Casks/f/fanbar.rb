cask "fanbar" do
  version "0.17.0"
  sha256 "e8f926c5bb2040a4b5cc4ab60bd9c793a0b94f025e697d6a8c39b8a787c3fc82"

  url "https://github.com/helson-lin/FanBar/releases/download/v#{version}/FanBar-#{version}.dmg"
  name "FanBar"
  desc "Menu bar temperature monitor and fan controller"
  homepage "https://getfanbar.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "FanBar.app"
  binary "#{appdir}/FanBar.app/Contents/Helpers/fanbar"

  uninstall launchctl: [
              "local.fanbar.app",
              "local.fanbar.helper",
              "local.fanbar.helper.plist",
            ],
            quit:      "local.fanbar.app",
            delete:    [
              "/Library/LaunchDaemons/local.fanbar.helper.plist",
              "/Library/PrivilegedHelperTools/local.fanbar.helper",
            ]

  zap trash: [
    "~/Library/Application Scripts/64S5F787T9.local.fanbar.app",
    "~/Library/Application Scripts/local.fanbar.app.widget",
    "~/Library/Application Support/FanBar",
    "~/Library/Caches/local.fanbar.app",
    "~/Library/Containers/local.fanbar.app.widget",
    "~/Library/Group Containers/64S5F787T9.local.fanbar.app",
    "~/Library/HTTPStorages/local.fanbar.app",
    "~/Library/HTTPStorages/local.fanbar.app.binarycookies",
    "~/Library/LaunchAgents/local.fanbar.app.plist",
    "~/Library/Preferences/local.fanbar.app.plist",
    "~/Library/Saved Application State/local.fanbar.app.savedState",
  ]
end
