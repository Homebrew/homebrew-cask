cask "deepchat" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "745b67da8ae91b2e80c6147b53750aa5b5c659b296e3c233bfeeb0bf5f8ddf75",
         intel: "be0bb0cfc49841e3f5ff401e524d6309331d60d3fbdf64d000bdc4101e7330b9"

  url "https://github.com/ThinkInAIXYZ/deepchat/releases/download/v#{version}/DeepChat-#{version}-mac-#{arch}.dmg"
  name "DeepChat"
  desc "AI assistant"
  homepage "https://deepchat.thinkinai.xyz/", browsed: "2026-09-26"

  livecheck do
    url "https://github.com/ThinkInAIXYZ/deepchat/releases/latest/download/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "DeepChat.app"
  binary "#{appdir}/DeepChat.app/Contents/MacOS/DeepChat", target: "deepchat"

  uninstall quit: "com.wefonk.deepchat"

  zap trash: [
    "~/.deepchat",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.wefonk.deepchat.sfl*",
    "~/Library/Application Support/DeepChat",
    "~/Library/Logs/DeepChat",
    "~/Library/Preferences/com.wefonk.deepchat.plist",
    "~/Library/Saved Application State/com.wefonk.deepchat.savedState",
  ]
end
