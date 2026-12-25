cask "plexamp" do
  arch arm: "aarch64", intel: "x86_64"

  version "5.0.1"
  sha256 arm:   "d85e55ea2d3081b76c890b74b11bd5d275476129344ccc58ae5f500c037ca3b6",
         intel: "1746c2dd3b194fb3dff8dbca9463a27e858c5bb6770aa548ad16c0305a2c0a92"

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
