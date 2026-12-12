cask "paperweight" do
  version "1.2.1"
  sha256 "d015036f8e5f90676cef9ddcbb8d725d3ff00af5270b8ec006b2bb709ef82324"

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
    "~/Library/Application Support/paperweight/Cache",
    "~/Library/Application Support/paperweight/GPUCache",
    "~/Library/Caches/email.paperweight",
    "~/Library/Caches/email.paperweight.ShipIt",
    "~/Library/Caches/paperweight-updater",
    "~/Library/Preferences/email.paperweight.plist",
  ]
end
