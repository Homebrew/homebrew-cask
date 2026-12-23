cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2205"
  sha256 arm:   "4cd9d5ec07e007a0e6d27aad13440031fd3040a42279a166e4f2e6c01c133820",
         intel: "fceebf41ec77fda5ee0ae17366c692ffdfdc5a9ec00b6192413bcab623b044db"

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
