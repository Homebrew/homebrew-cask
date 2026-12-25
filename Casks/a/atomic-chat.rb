cask "atomic-chat" do
  version "3.0.0"
  sha256 "3a613b75dbaff69d7017888399daffaa0901998994a22b74a0451c7931e4934b"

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
