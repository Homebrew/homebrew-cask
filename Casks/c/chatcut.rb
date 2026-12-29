cask "chatcut" do
  arch arm: "arm64", intel: "x64"

  version "0.12.31"
  sha256 arm:   "555edb79f5919102f7533620508087b9f4ea0d2c613357851d525036cc2381c5",
         intel: "fab390d06d1f5d8d928cf968da041a029cebbabe4e66ce66c5e30ae21f696d5a"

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
