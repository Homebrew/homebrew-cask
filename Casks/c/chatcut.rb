cask "chatcut" do
  arch arm: "arm64", intel: "x64"

  version "0.12.23"
  sha256 arm:   "1250de846b4007ac65c459dcfe0c640591d3344bb77176c4f1e926608e37fd66",
         intel: "785d77188fed3b05e2eae6763ce9730997eb5add40290615a859518210d99c79"

  url "https://api.chatcut.io/desktop/update/global/ChatCut-#{version}-#{arch}.dmg"
  name "ChatCut"
  desc "Video editor controlled through chat"
  homepage "https://chatcut.io/"

  livecheck do
    url "https://api.chatcut.io/desktop/update/global/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "ChatCut.app"

  uninstall quit: "io.chatcut.desktop"

  zap trash: [
        "~/.config/chatcut",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.chatcut.desktop.sfl*",
        "~/Library/Caches/chatcut-desktop-updater",
        "~/Library/Caches/io.chatcut.desktop",
        "~/Library/Caches/io.chatcut.desktop.ShipIt",
        "~/Library/HTTPStorages/io.chatcut.desktop",
        "~/Library/Logs/ChatCut",
        "~/Library/Preferences/ByHost/io.chatcut.desktop.ShipIt.*.plist",
        "~/Library/Preferences/io.chatcut.desktop.plist",
        "~/Library/Saved Application State/io.chatcut.desktop.savedState",
      ],
      rmdir: "~/Library/Application Support/ChatCut"
end
