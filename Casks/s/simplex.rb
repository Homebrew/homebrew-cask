cask "simplex" do
  arch arm: "aarch64", intel: "x86_64"

  version "7.1.10"
  sha256 arm:   "e17d3989c81a004439ffea7c47a6c93e0e94ddba791190b919201c3a78e86127",
         intel: "3d7c60b29275bd2705f155beb809ffa602fc1fea7bf4ef6cc21211f8974b6345"

  url "https://github.com/simplex-chat/simplex-chat/releases/download/v#{version}/simplex-desktop-macos-#{arch}.dmg"
  name "SimpleX Chat"
  desc "Messenger for SimpleX protocol"
  homepage "https://simplex.chat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SimpleX.app"

  zap trash: [
    "~/Library/Preferences/chat.simplex.app.plist",
    "~/Library/Saved Application State/chat.simplex.app.savedState",
  ]
end
