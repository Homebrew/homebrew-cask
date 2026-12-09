cask "athas" do
  arch arm: "aarch64", intel: "x64"

  version "0.21.0"
  sha256 arm:   "544910f67d2e8c806b2c44ce5fcd1a1ea8ef77795eaa37e2e876b6f5225cb61f",
         intel: "45294b462d51ad45b0060ecb8f5bd2edcf5850ea67a7ad4ef6c9de6e77bc3fad"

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
