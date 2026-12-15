cask "jellybox" do
  version "2.14.0"
  sha256 "4a6c922170d27328f7f0181504346c318cb72b839626c7fae442c9ee9e91de7f"

  url "https://github.com/avdept/JellyBoxPlayer/releases/download/v#{version}/JellyBox-notarized.dmg"
  name "JellyBox"
  desc "Music player for Jellyfin, Navidrome and Emby servers"
  homepage "https://jellybox.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "JellyBox.app"

  zap trash: [
    "~/Library/Application Support/com.prodigytech.jellybox",
    "~/Library/Caches/com.prodigytech.jellybox",
    "~/Library/HTTPStorages/com.prodigytech.jellybox",
    "~/Library/Preferences/com.prodigytech.jellybox.plist",
    "~/Library/Saved Application State/com.prodigytech.jellybox.savedState",
  ]
end
