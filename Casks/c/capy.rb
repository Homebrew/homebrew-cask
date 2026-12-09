cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.11.1"
  sha256 arm:   "30d755c663e1e413d1f1a14cf916ac64305353981d8bd15671fa1ec6b42a9dea",
         intel: "76ad0d8906090b5287af2c412554ef71ab52ba1c87a5af42066d0f74297ace0d"

  url "https://downloads.capy.ai/stable/Capy-#{version}-#{arch}.dmg"
  name "Capy"
  desc "Desktop app for coding agents"
  homepage "https://capy.ai/"

  livecheck do
    url "https://downloads.capy.ai/stable/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Capy.app"

  uninstall quit: "ai.capy.desktop"

  zap trash: [
    "~/Library/Application Support/Capy",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.capy.desktop.sfl*",
    "~/Library/Preferences/ai.capy.desktop.plist",
  ]
end
