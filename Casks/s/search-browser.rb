cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.23"
  sha256 arm:   "c2391df28bff5ba65ac42f27f2d3103c493d1158407961ef84f57b8d9093fad2",
         intel: "016deb6f52d3758c104a122ca0cb3b660a1e4abba62cb3e24a26714dbaabd81e"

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
