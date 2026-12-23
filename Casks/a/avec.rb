cask "avec" do
  version "1.0.1"
  sha256 :no_check

  url "https://api.net.inc/api/desktop/download/latest"
  name "Avec"
  desc "Email client for Gmail"
  homepage "https://www.avec.ai/"

  livecheck do
    url :url
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Avec.app"

  uninstall quit: "inc.net.avec.desktop"

  zap trash: [
    "~/Library/Application Support/Avec",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/inc.net.avec.desktop.sfl*",
    "~/Library/Preferences/inc.net.avec.desktop.plist",
  ]
end
