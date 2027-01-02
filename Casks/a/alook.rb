cask "alook" do
  arch arm: "aarch64", intel: "x64"

  version "27.1.101"
  sha256 arm:   "b4b04564913307b4239d383d56e218497175c2c0614edaf3326f3b137d932aab",
         intel: "bed1fb6e8f17e303d9069d05743261029640a9868cf4ff5f0f25d1a9e6d4943e"

  url "https://github.com/alookai/alook/releases/download/v#{version}/Alook_#{version}_#{arch}.dmg",
      verified: "github.com/alookai/alook/"
  name "Alook"
  desc "Multiplayer AI team chat workspace for humans and local coding agents"
  homepage "https://alook.ai/multiplayer-ai"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Alook.app"

  uninstall quit: "ai.alook.desktop"

  zap trash: [
    "~/Library/Application Support/ai.alook.desktop",
    "~/Library/Caches/ai.alook.desktop",
    "~/Library/Logs/ai.alook.desktop",
    "~/Library/Preferences/ai.alook.desktop.plist",
    "~/Library/WebKit/ai.alook.desktop",
  ]
end
