cask "newdee-magpie" do
  version "0.6.21"
  sha256 "06431db1dd4668dffe7c75b71791b707a8feb91d59bb60d2f6286ffb60f8c2f8"

  url "https://github.com/newdee/magpie/releases/download/v#{version}/magpie_#{version}_aarch64.dmg"
  name "magpie"
  desc "Local search and application launcher"
  homepage "https://dfine.tech/magpie/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "magpie"
  depends_on arch: :arm64
  depends_on :macos

  app "magpie.app"

  uninstall quit: "com.dfine.magpie"

  zap trash: [
    "~/Library/Application Support/com.dfine.magpie",
    "~/Library/Caches/com.dfine.magpie",
    "~/Library/LaunchAgents/magpie.plist",
    "~/Library/Logs/com.dfine.magpie",
    "~/Library/Preferences/com.dfine.magpie.plist",
    "~/Library/Saved Application State/com.dfine.magpie.savedState",
    "~/Library/WebKit/com.dfine.magpie",
  ]
end
