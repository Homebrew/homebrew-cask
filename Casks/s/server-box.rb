cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2155"
  sha256 arm:   "245454e9beeb98732b8d279a718d63c8e4d494e96eb3dc93cdb9b202db87fa52",
         intel: "092751f464200d4f81991c06f85d848a91a3f648d0130f9a357556f4108b529e"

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
