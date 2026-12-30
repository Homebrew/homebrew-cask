cask "deepchat" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "385b489d62bb52c9654fad87d6ed8a902c0662acaf8811250f8886bddcacf7d4",
         intel: "a74028bf8569bfb9e2cdea496ae947d7b0d29bb656500b76af03b709aa1bc0c7"

  url "https://github.com/ThinkInAIXYZ/deepchat/releases/download/v#{version}/DeepChat-#{version}-mac-#{arch}.dmg"
  name "DeepChat"
  desc "AI assistant"
  homepage "https://deepchat.thinkinai.xyz/", browsed: "2026-09-26"

  livecheck do
    url "https://github.com/ThinkInAIXYZ/deepchat/releases/latest/download/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :sonoma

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
