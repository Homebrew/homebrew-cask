cask "atomic-chat" do
  version "3.0.1"
  sha256 "191d49950f16d5c01fdfa7fdb5a053e4a9ce5740ca720aa5abbfa1834177563e"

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
