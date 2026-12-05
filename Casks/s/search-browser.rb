cask "search-browser" do
  arch intel: "-Intel"

  version "1.0.25"
  sha256 arm:   "aff914c5bdbffd88b89a5c3a78ed5187b003f649e6d8197212b0355bad427a8c",
         intel: "fbb9582c3d93cdb632f3789e2263107751fe01680fb12b2f2be5d4d3c46d5595"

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
