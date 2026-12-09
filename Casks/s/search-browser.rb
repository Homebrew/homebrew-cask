cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.28"
  sha256 arm:   "5613dc24b03fd66d01230b5bd33b785357a762990d4c779d5cd7bec9231549ac",
         intel: "0a40c96618fc7031e2430834a83068cf9ea699387efa851772d72334a4f7dda6"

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
