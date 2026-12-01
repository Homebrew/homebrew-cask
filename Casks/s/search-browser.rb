cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.24"
  sha256 arm:   "8aee7760ab2bd4aa80f7c8ea3fb76de23a9e46e17b35d35959c52da95ab81d21",
         intel: "3bcd420cac42ff41bea8bcbc5040c002e17da80c098b219b1964364a139a05e3"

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
