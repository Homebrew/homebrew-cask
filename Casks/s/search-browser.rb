cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.30"
  sha256 arm:   "c3cf7e085b304add7950a6b5d1848653e68d2475a7e2a9bc9c9eac013fe88875",
         intel: "1ff8499bd9f4174f298ff5b3e5f1994afb5f2d7f4ba7d76a20cf3ed2c2542c28"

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
