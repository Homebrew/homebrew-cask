cask "numara" do
  arch arm: "arm64", intel: "x64"

  version "8.2.0"
  sha256 arm:   "812eb11a11907d360352ca468494d0a320079c2e794c35ba4b0918789a36aa3e",
         intel: "857dc4abcb00f030371c7bad123f49e04418c08a8f80f5ce3fba651f096180c4"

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
