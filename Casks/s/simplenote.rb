cask "simplenote" do
  version "2.27.2"
  sha256 "0080503aed133ed392533df17c2cd42bbe4709ff7500c520ed55e77b9323e179"

  url "https://github.com/Automattic/simplenote-electron/releases/download/v#{version}/Simplenote-macOS-#{version}.dmg"
  name "Simplenote"
  desc "React client for Simplenote"
  homepage "https://github.com/Automattic/simplenote-electron"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Simplenote.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.automattic.simplenote.sfl*",
    "~/Library/Application Support/Simplenote",
    "~/Library/Caches/com.automattic.simplenote",
    "~/Library/Caches/com.automattic.simplenote.ShipIt",
    "~/Library/Preferences/com.automattic.simplenote.plist",
    "~/Library/Saved Application State/com.automattic.simplenote.savedState",
  ]
end
