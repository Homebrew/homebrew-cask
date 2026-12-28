cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.31"
  sha256 arm:   "53c3cdfa77a03cdb223ec1de5ea55390b5d22e99516ac5813fec5b3237a3cb49",
         intel: "e0202b848eb5058242e515ecfdf27b4eaa63112538cf6ebba01695bda862b2c5"

  url "https://github.com/driceroland/Search/releases/download/v#{version}/Search#{arch}.dmg"
  name "Search"
  desc "WebKit-based web browser"
  homepage "https://officecommun.com/search"

  auto_updates true
  depends_on macos: :sonoma

  app "Search.app"

  zap trash: [
    "~/Library/Application Support/Search",
    "~/Library/Caches/com.officecommun.search",
    "~/Library/HTTPStorages/com.officecommun.search",
    "~/Library/HTTPStorages/com.officecommun.search.binarycookies*",
    "~/Library/Preferences/com.officecommun.search.plist",
    "~/Library/WebKit/com.officecommun.search",
  ]
end
