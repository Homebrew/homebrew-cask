cask "chatcut" do
  arch arm: "arm64", intel: "x64"

  version "0.12.28"
  sha256 arm:   "cda14d6a941dada7609df7c225a8e89e879383151617ed34ffed362cd9776dff",
         intel: "d7bb3702ae473f4518df1e2db7c85cf85f50e3b5c8e61355ae31647b2daa3054"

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
