cask "picgo" do
  arch arm: "arm64", intel: "x64"

  version "3.0.5"
  sha256 arm:   "a98a87a9fb2a6d52c981ab9c70e0dedf87d711289d2fa040676231e13b2bdf6e",
         intel: "8d25999fa88e73c750800d2e2926b16e45e5f4a07e39e55b3996518b8dfc981d"

  url "https://github.com/Molunerfinn/PicGo/releases/download/v#{version}/PicGo-#{version}-#{arch}.dmg"
  name "PicGo"
  desc "Tool for uploading images"
  homepage "https://picgo.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "PicGo.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.molunerfinn.picgo.sfl*",
    "~/Library/Application Support/picgo",
    "~/Library/Preferences/com.molunerfinn.picgo.plist",
    "~/Library/Services/Upload pictures with PicGo.workflow",
  ]
end
