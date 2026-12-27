cask "paperweight" do
  version "1.3.0"
  sha256 "f7decf7c191f185516cfbcd045d5bdb07078b7a85a0c1508a7ffa711c18aefb2"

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
