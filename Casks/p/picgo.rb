cask "picgo" do
  arch arm: "arm64", intel: "x64"

  version "3.1.0"
  sha256 arm:   "982de0552ea16f06393803240785eee34ba95a6549a2edcb44faedf6deeb9a95",
         intel: "75a9a6340151fd3374732c63ed36e6bf200364edd6df766b9acfa092ff1ab762"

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
