cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2072"
  sha256 arm:   "504d0382686e4eecbf3f807e9b57fd096ba4aff486045f8a1852799018a1cd86",
         intel: "91eef01c040f66d401e39098504c3ec2c36891ed56c281913e21c02194f79563"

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
