cask "athas" do
  arch arm: "aarch64", intel: "x64"

  version "0.21.2"
  sha256 arm:   "951f5a0f4fd22210b91f5b75733456b14357008400614466c4ab4b06c4d96f4d",
         intel: "369f7d567a41fa94c62bca26c97f6a6733b59552f00d0e6f4d44e8a136c8f05e"

  url "https://github.com/athasdev/athas/releases/download/v#{version}/Athas_#{version}_#{arch}.dmg"
  name "Athas"
  desc "Lightweight code editor"
  homepage "https://athas.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Athas.app"

  uninstall quit: "com.code.athas"

  zap trash: [
    "~/Library/Application Support/com.code.athas",
    "~/Library/Application Support/dev.athas.app",
    "~/Library/Caches/com.code.athas",
    "~/Library/Logs/com.code.athas",
    "~/Library/Logs/dev.athas.app",
    "~/Library/Preferences/com.code.athas.plist",
    "~/Library/WebKit/com.code.athas",
  ]
end
