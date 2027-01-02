cask "atomic-chat" do
  version "3.0.3"
  sha256 "8e1cc90a37434c886235be743ad1b1958bc7ec818a29e59826bd6859e4b14296"

  url "https://github.com/AtomicBot-ai/Atomic-Chat/releases/download/v#{version}/Atomic.Chat_#{version}_universal.dmg"
  name "Atomic Chat"
  desc "Chat client and local inference server for large language models"
  homepage "https://atomic.chat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Atomic Chat.app"

  uninstall quit: "chat.atomic.app"

  zap trash: [
    "~/Library/Application Support/Atomic Chat",
    "~/Library/Application Support/chat.atomic.app",
    "~/Library/Caches/chat.atomic.app",
    "~/Library/Preferences/chat.atomic.app.plist",
    "~/Library/WebKit/chat.atomic.app",
  ]
end
