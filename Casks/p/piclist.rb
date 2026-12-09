cask "piclist" do
  arch arm: "arm64", intel: "x64"

  version "3.7.0"
  sha256 arm:   "8f55bf1a5df1d039e495dadae691cb0e10c3e90983e692da2858bd07eec101d8",
         intel: "4845e0af4e10f9e9879158f7a54c19a8b7c5c0fbf8cb5295de80ce0b09ce2ce1"

  url "https://github.com/Kuingsmile/PicList/releases/download/v#{version}/PicList-#{version}-#{arch}.dmg"
  name "PicList"
  desc "Cloud storage manager tool"
  homepage "https://piclist.cn/"

  livecheck do
    url "https://release.piclist.cn/latest/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "PicList.app"

  zap trash: [
    "~/Library/Application Support/piclist",
    "~/Library/Preferences/com.kuingsmile.piclist.plist",
    "~/Library/Saved Application State/com.kuingsmile.piclist.savedState",
  ]
end
