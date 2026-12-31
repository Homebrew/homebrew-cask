cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.14.2"
  sha256 arm:   "a571e51115b5a119f5e37dbcbcd97b90d3a270d5a339071e764cb1342c4baf30",
         intel: "cc4be8cefff86b9f7bdf16a4cb71665e2aeb839ef789732e2f13bf201ca8893d"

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
