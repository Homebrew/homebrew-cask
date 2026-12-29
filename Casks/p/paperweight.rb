cask "paperweight" do
  version "1.4.0"
  sha256 "119a31154a2c43cf91468e4c49dcb011bb13c8027fc608e80329483fc1f88129"

  url "https://github.com/wslyvh/paperweight/releases/download/v#{version}/Paperweight-#{version}.dmg"
  name "Paperweight"
  desc "Inbox scanner for finding personal data held by companies"
  homepage "https://www.paperweight.email/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Paperweight.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/email.paperweight.sfl*",
    "~/Library/Application Support/paperweight/Cache",
    "~/Library/Application Support/paperweight/GPUCache",
    "~/Library/Caches/email.paperweight",
    "~/Library/Caches/email.paperweight.ShipIt",
    "~/Library/Caches/paperweight-updater",
    "~/Library/Logs/paperweight",
    "~/Library/Preferences/email.paperweight.plist",
  ]
end
