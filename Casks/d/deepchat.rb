cask "deepchat" do
  arch arm: "arm64", intel: "x64"

  version "1.1.5"
  sha256 arm:   "98562add1115e3aa8c20ab00399248272eda1ff2aa422eb3acb0142706c4e955",
         intel: "94965bb1f69b517855caba34806e026a722e26c655ae4dc1aa7f371c3d65cea9"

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

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.wefonk.deepchat.sfl*",
    "~/Library/Application Support/DeepChat",
    "~/Library/Logs/DeepChat",
    "~/Library/Preferences/com.wefonk.deepchat.plist",
    "~/Library/Saved Application State/com.wefonk.deepchat.savedState",
  ]
end
