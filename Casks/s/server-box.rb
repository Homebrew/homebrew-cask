cask "server-box" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2129"
  sha256 arm:   "1421b3d9528b6fbe720ff4c61310c516e2d1889da73f4c3bb11b1d08c27d9bb3",
         intel: "fa1ca45c40c9f9e05024f8c7876fb56d5121c39b819774bd8998b28491dbd4d2"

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
