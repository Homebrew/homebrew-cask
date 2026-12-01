cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.1989"
  sha256 arm:   "a28a9924d296d0b69f3802ef8985d21cdefa91ac5780adbda267a74bae4c2e29",
         intel: "2dc5fb11798797eca379162d6123bd204574f05d2390089e55749e0aab3d39fb"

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
