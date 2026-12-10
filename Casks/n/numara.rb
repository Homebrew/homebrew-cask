cask "numara" do
  arch arm: "arm64", intel: "x64"

  version "8.2.1"
  sha256 arm:   "faee51461075d857978252d61f4801121b7995b7ad555be0ff4d35f7e76b0393",
         intel: "b6c4888773c9fd040ebe59abdcbe9e4d9ef87aaa078cbf806745e1f26d63effb"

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
