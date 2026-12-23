cask "capy" do
  arch arm: "arm64", intel: "x64"

  version "0.13.2"
  sha256 arm:   "a534a8a843b5e60ccd774198bf0dfb192e1074d7c85e65e59d98c322296321cb",
         intel: "18f74355eb769728642c9f5a646facd362f51b183d6a13a3dd5d10de144f301d"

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
