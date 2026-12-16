cask "numara" do
  arch arm: "arm64", intel: "x64"

  version "8.2.2"
  sha256 arm:   "eee1bfeabbe9c63c86ecb9e963460af2c4f2ef70ba46251cf495e8e6b2fc2d5f",
         intel: "95d774d026cedb739661e9fc64fa08fec8e2ebb701a0036f5a6a2d3b8d9b74fb"

  url "https://github.com/bornova/numara-calculator/releases/download/v#{version}/Numara-#{version}-#{arch}.dmg"
  name "Numara"
  desc "Notepad calculator"
  homepage "https://numara.io/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "Numara.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.numara.app.sfl*",
    "~/Library/Application Support/Numara",
    "~/Library/Caches/com.numara.app",
    "~/Library/Caches/com.numara.app.ShipIt",
    "~/Library/Caches/numara-updater",
    "~/Library/HTTPStorages/com.numara.app",
    "~/Library/Logs/Numara",
    "~/Library/Preferences/com.numara.app.plist",
    "~/Library/Saved Application State/com.numara.app.savedState",
  ]
end
