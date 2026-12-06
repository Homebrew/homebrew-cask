cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2028"
  sha256 arm:   "dcfe760704e11e3dfb08021a907948f77ebf1a9fc49693d6341d9bd6ff6f773e",
         intel: "3623da658611b6be3a664ee01459fb5e3ef53ef09b92cdd21dd85be6a5896fb5"

  url "https://github.com/lollipopkit/flutter_server_box/releases/download/v#{version}/ServerBox-#{version}-#{arch}.dmg"
  name "ServerBox"
  desc "App for monitoring server status with SSH terminal, SFTP, Container management"
  homepage "https://github.com/lollipopkit/flutter_server_box"

  depends_on macos: :ventura

  app "Server Box.app"

  zap trash: [
    "~/Library/Application Support/com.lollipopkit.toolbox",
    "~/Library/Application Support/ServerBox",
    "~/Library/Caches/com.lollipopkit.toolbox",
    "~/Library/Preferences/com.lollipopkit.toolbox.plist",
  ]
end
