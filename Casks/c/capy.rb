cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.12.1"
  sha256 arm:   "324c569445ada85123674e96dd0e0985b40917c3a506f4046ad4fe399533abd8",
         intel: "46ed0425615f5b1cca08f682bafdd82ef618aaf6ec250cd7e63495cd9fa4d07d"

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
