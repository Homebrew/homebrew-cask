cask "irbis-zen" do
  arch arm: "arm64", intel: "amd64"

  version "0.31.2"
  sha256 arm:   "8c967c659aa0009835d81c04cbe301fe772e18bc1368fa976dab0685f4f55275",
         intel: "6c1709492834e5e4e8c947ff685598fdf5917e79648f75f8f712256cfbfa64f3"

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
