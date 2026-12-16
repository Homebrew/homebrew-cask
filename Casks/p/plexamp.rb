cask "plexamp" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.75.0"
  sha256 arm:   "1b58289a367ca5bc28ce008cde52e111deda1c3b12a38c53a4296ebdb590dcc0",
         intel: "e5973d0a3561d40de9967bd7f1231e14ef8cd4c0758a675f324c7e72807c442e"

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
