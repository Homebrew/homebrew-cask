cask "athas" do
  arch arm: "aarch64", intel: "x64"

  version "0.20.0"
  sha256 arm:   "9c57095e101ab90cdd65b989145a168f6cf78dbca1a6ddc0f1c659d23e1283cb",
         intel: "d8196dae57faeaa8b1f8227756a91352aee8b46563a56807b8bbedb12f5678ff"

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
