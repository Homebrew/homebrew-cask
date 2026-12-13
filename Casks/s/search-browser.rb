cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.29"
  sha256 arm:   "e99abd71d06d16a7e44c009f82f8c687fdca7e3e4984a1e56fc3100e82ced205",
         intel: "b27cbc2df086050f910e38c759ff1ed1b6bbd4c3b0c08d84b9c31534ce487b81"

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
