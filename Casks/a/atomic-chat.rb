cask "atomic-chat" do
  version "3.0.2"
  sha256 "ddd9452d5049fdf4f9a8cadf73e564b3978808dea019448ac7b1f013c65b33e2"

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
