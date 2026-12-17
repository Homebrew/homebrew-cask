cask "moonfin" do
  version "3.2.0"
  sha256 "55ade681683d026ff4801d80b9146efde77a940dfa1f43875276186203b0413e"

  url "https://github.com/Moonfin-Client/Moonfin-Core/releases/download/#{version}/Moonfin_macOS_v#{version}.dmg"
  name "Moonfin"
  desc "Media streaming client for Jellyfin and Emby"
  homepage "https://moonfin.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Moonfin.app"

  zap trash: [
        "/Library/Preferences/org.moonfin.app.plist",
        "~/Documents/Moonfin/DB/offline.db",
        "~/Library/Application Support/org.moonfin.app",
        "~/Library/Caches/org.moonfin.app",
        "~/Library/Preferences/org.moonfin.app.plist",
      ],

      rmdir: "~/Documents/Moonfin"
end
