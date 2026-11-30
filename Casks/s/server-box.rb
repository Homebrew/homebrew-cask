cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.1986"
  sha256 arm:   "3a1c8c1d3d1d9826c533b97bc0902d17c8590483ebc25e98940fe1825c9eecd3",
         intel: "8bdda17695e078f73405920060c1d427ed2568b572b00ba13e76641cf5b63fbd"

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
