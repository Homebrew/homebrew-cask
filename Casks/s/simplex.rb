cask "simplex" do
  arch arm: "aarch64", intel: "x86_64"

  version "7.1.7"
  sha256 arm:   "9fc0ec7d4bff02195cc8fa3221cdda6bfb79d662ef8822a85b67a02f19e0dbfa",
         intel: "55cfcc7fd3494e689e46168fa75ba21f9bc4e252c78628f914a4277354966d62"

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
