cask "qoder" do
  arch arm: "arm64", intel: "x64"

  version "0.6.2"
  sha256 arm:   "0d5b6ee2642b6a4b4ed53a774107b2623ce5602c4e22de242ebe33782218250b",
         intel: "d25d0452b5830c39bfca9acce06e12ceca6111d86c96257d3a0498dd2a4e582c"

  url "https://download.qoder.com/qoder-app/releases/#{version}/Qoder-mac-#{arch}.zip"
  name "Qoder"
  desc "Agentic coding platform"
  homepage "https://qoder.com/"

  livecheck do
    url "https://download.qoder.com/qoder-app/releases/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Qoder.app"

  uninstall quit: "com.qoder.app"

  zap trash: [
    "~/.qoder",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.qoder.app.sfl*",
    "~/Library/Application Support/com.qoder.app.stable",
    "~/Library/Preferences/com.qoder.app.plist",
  ]
end
