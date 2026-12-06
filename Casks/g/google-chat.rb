cask "google-chat" do
  version "20.11.241"
  sha256 "75821a29aebae89b92acc583129515a21788e7fdf6e62c7aa2b0cfcfeb748446"

  url "https://dl.google.com/chat/#{version}/InstallHangoutsChat.dmg"
  name "Chat"
  desc "Desktop client for Google Workspace messaging and group conversations"
  homepage "https://gsuite.google.com/products/chat/"

  disable! date: "2026-01-23", because: :discontinued

  depends_on :macos

  app "Chat.app"

  zap trash: [
    "~/Library/Application Support/Chat",
    "~/Library/Logs/Chat",
    "~/Library/Preferences/com.google.chat*",
    "~/Library/Saved Application State/com.google.chat.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
