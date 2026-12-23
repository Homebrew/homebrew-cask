cask "athas" do
  arch arm: "aarch64", intel: "x64"

  version "0.21.3"
  sha256 arm:   "58bfba4c7aedd4703dc2d41aa43dea275a444039d1f3f15bb7c60022d19ddaef",
         intel: "3cf008f18e6cabed43540f477fe0c85b4f307ef2ac69f0488e541d47e7644194"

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
