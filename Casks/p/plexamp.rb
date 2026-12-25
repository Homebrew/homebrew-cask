cask "plexamp" do
  arch arm: "aarch64", intel: "x86_64"

  version "5.0.2"
  sha256 arm:   "1315f824f7ee7053ebe133481ec0375bbaa74fc8d19b987e9da2dec7f0e9175d",
         intel: "043e9c5f5def721fd08b2ef4a7daea963c21437068338b999099d23f499e845a"

  url "https://plexamp.plex.tv/desktop/Plexamp-#{version}-#{arch}.dmg"
  name "Plexamp"
  desc "Music player focusing on visuals"
  homepage "https://plexamp.com/"

  livecheck do
    url "https://plexamp.plex.tv/desktop/tauri-update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Plexamp.app"

  zap trash: [
    "~/Library/Application Support/Caches/plexamp-updater",
    "~/Library/Application Support/Plexamp",
    "~/Library/Application Support/tv.plex.plexamp",
    "~/Library/Caches/Plexamp",
    "~/Library/Caches/tv.plex.plexamp*",
    "~/Library/Logs/Plexamp",
    "~/Library/Preferences/tv.plex.plexamp.plist",
    "~/Library/Saved Application State/tv.plex.plexamp.savedState",
    "~/Library/WebKit/tv.plex.plexamp",
  ]
end
