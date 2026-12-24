cask "chatcut" do
  arch arm: "arm64", intel: "x64"

  version "0.12.29"
  sha256 arm:   "2b173ee364b1551414ef3abdd5d3cef9a30f0c7bc54613b652620e26a01c63d7",
         intel: "682bb2414653d1430136e8564be620008047e1d57c753ad19a8608fc92a5c57d"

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
