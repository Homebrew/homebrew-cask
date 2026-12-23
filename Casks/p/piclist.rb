cask "piclist" do
  arch arm: "arm64", intel: "x64"

  version "3.7.1"
  sha256 arm:   "c791b77e37f1766b95dad15c8e1fd1f2518465fa44a4daf96602d7c7f1a7c7f1",
         intel: "9ece5b44712304bf934d00ea1795ac509cbd49022010d31eb2485dcb1b1c38e6"

  url "https://github.com/Kuingsmile/PicList/releases/download/v#{version}/PicList-#{version}-#{arch}.dmg"
  name "PicList"
  desc "Cloud storage manager tool"
  homepage "https://piclist.cn/"

  livecheck do
    url "https://release.piclist.cn/latest/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "PicList.app"

  zap trash: [
    "~/Library/Application Support/piclist",
    "~/Library/Preferences/com.kuingsmile.piclist.plist",
    "~/Library/Saved Application State/com.kuingsmile.piclist.savedState",
  ]
end
