cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2304"
  sha256 arm:   "fbabe3733ac937745fd03be84ff0236e740661223ad0e1ce2a2efc154bd845e2",
         intel: "7e6d8c1a93d16ea0a61b68c23a78bfeb0887e465bf9c8fa09276398e2c06ca8f"

  url "https://github.com/lollipopkit/flutter_server_box/releases/download/v#{version}/ServerBox-#{version}-#{arch}.dmg"
  name "ServerBox"
  desc "App for monitoring server status with SSH terminal, SFTP, Container management"
  homepage "https://github.com/lollipopkit/flutter_server_box"

  depends_on macos: :ventura

  app "Server Box.app"

  zap trash: [
    "~/Library/Application Scripts/BA88US33G6.com.lollipopkit.toolbox",
    "~/Library/Application Scripts/com.lollipopkit.toolbox.StatusWidget",
    "~/Library/Application Support/com.lollipopkit.toolbox",
    "~/Library/Application Support/ServerBox",
    "~/Library/Caches/com.lollipopkit.toolbox",
    "~/Library/Containers/com.lollipopkit.toolbox.StatusWidget",
    "~/Library/Group Containers/BA88US33G6.com.lollipopkit.toolbox",
    "~/Library/Preferences/com.lollipopkit.toolbox.plist",
  ]
end
