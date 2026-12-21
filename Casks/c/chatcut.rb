cask "chatcut" do
  arch arm: "arm64", intel: "x64"

  version "0.12.27"
  sha256 arm:   "3937e31a28321d85ff3d8e2f73a0b42b60846d8663a4c8ffa3928e8274b8ae93",
         intel: "bfa39e208677d3237ffae4ae16960b82bc31d94dc0240554c0af635818b00cd3"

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
