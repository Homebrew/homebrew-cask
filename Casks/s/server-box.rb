cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2209"
  sha256 arm:   "de6e4b316626d8b9898ba4ade80af12f29face15b4c019fed5ea9579c3f02ab1",
         intel: "03462c6a575341a40db20df92b1502ae4e911d814c30c3f7efc92999a2b8a2e3"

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
