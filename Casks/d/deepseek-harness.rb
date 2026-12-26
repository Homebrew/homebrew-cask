cask "deepseek-harness" do
  version "0.4.0-rc.1"
  sha256 "22a32eee02d4d61c4d5349da15d9701eae8495de85a4995c9090195acc5e3a19"

  url "https://download.deepseek.com/dsh-desk/bin/mac-arm64/stable/deepseek-harness-#{version}-mac-arm64.zip"
  name "DeepSeek Harness"
  desc "Plugin-based AI agent desktop application"
  homepage "https://www.deepseek.com/harness/"

  livecheck do
    url "https://download.deepseek.com/dsh-desk/feeds/mac-arm64/stable-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "DeepSeek Harness.app"

  uninstall quit: "com.deepseek.dsh"

  zap trash: [
    "~/.dsh",
    "~/Library/Application Support/@deepseek-ai/dsh-desktop",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.deepseek.dsh.sfl*",
    "~/Library/Application Support/DeepSeek Harness",
    "~/Library/Caches/@deepseek-ai/dsh-desktop",
    "~/Library/Caches/@deepseek-aidsh-desktop-updater",
    "~/Library/Caches/com.deepseek.dsh",
    "~/Library/Caches/com.deepseek.dsh.ShipIt",
    "~/Library/HTTPStorages/com.deepseek.dsh",
    "~/Library/HTTPStorages/com.deepseek.dsh.binarycookies",
    "~/Library/Logs/@deepseek-ai/dsh-desktop",
    "~/Library/Logs/DeepSeek Harness",
    "~/Library/Preferences/com.deepseek.dsh.plist",
    "~/Library/Saved Application State/com.deepseek.dsh.savedState",
  ]
end
