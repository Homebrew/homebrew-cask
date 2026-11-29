cask "irbis-zen" do
  arch arm: "arm64", intel: "amd64"

  version "0.31.1"
  sha256 arm:   "76a24cd31f2edf838374af8f780411fba54d106fd42d2ef84d84fbceba4cc118",
         intel: "25abdbcf9d208a8743e57d3df48b2c902a7db102f18c5b4ef0c1020f3e7231d1"

  url "https://github.com/irbis-sh/zen-desktop/releases/download/v#{version}/Zen_darwin_#{arch}_noselfupdate.tar.gz"
  name "Zen"
  desc "System-wide ad-blocker and privacy guard"
  homepage "https://irbis.sh/zen/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "zen"
  depends_on macos: :ventura

  app "Zen.app"

  uninstall script: {
    executable:   "/Applications/Zen.app/Contents/MacOS/Zen",
    args:         ["--uninstall-ca"],
    must_succeed: false,
  }

  zap trash: [
    "~/Library/Application Support/Zen",
    "~/Library/Caches/net.zenprivacy.zen",
    "~/Library/Caches/Zen",
    "~/Library/LaunchAgents/net.zenprivacy.zen.plist",
    "~/Library/Logs/Zen",
    "~/Library/Preferences/net.zenprivacy.zen.plist",
    "~/Library/Saved Application State/net.zenprivacy.zen.savedState",
    "~/Library/WebKit/net.zenprivacy.zen",
  ]
end
