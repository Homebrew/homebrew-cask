cask "plexamp" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.75.1"
  sha256 arm:   "d5ee5b5517a28a481df2331f28ad497fa808302beb6879f651ab72c738570420",
         intel: "6cfde62f7836718f51343b102fb8a6fc80a29cc1adfe41511e1a490e3fa2d6e0"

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
