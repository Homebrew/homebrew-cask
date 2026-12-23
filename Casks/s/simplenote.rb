cask "simplenote" do
  version "2.27.3"
  sha256 "d8d54c6a1b89eba8a7ff7c0ea2bafaff9d77c5bb49ac189b575c1d1f2337b8e0"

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
