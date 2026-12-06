cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.26"
  sha256 arm:   "ab779910c3c6e82509da56d29829fcd12c82269c8d22b6d93d66916c14736ecc",
         intel: "552ae2acb1295e147eada5dee613a1a7a0c138c98cb56141ecbc995ba7a6d634"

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
