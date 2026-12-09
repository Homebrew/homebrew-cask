cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.27"
  sha256 arm:   "47ca33ad11b2e077c6620b9795581690da8eec3d6065b7880aaeff2e981e6d67",
         intel: "e763caec6ce1c2e9b2d26ba06010fee963a28e54af80a9ab9f09deff52be60fe"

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
