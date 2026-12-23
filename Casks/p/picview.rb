cask "picview" do
  arch arm: "arm64", intel: "x64"

  version "5.3.1"
  sha256 arm:   "9d01b74a6ec4e8cb3903f0b6a0a83226aad9533926bda171c256451f7a659c06",
         intel: "d637fa34f73722348523572008aefaa887de4d38e658a484f64157daba045e69"

  url "https://github.com/Ruben2776/PicView/releases/download/#{version}/PicView-#{version}-macOS-#{arch}.dmg"
  name "PicView"
  desc "Picture viewer"
  homepage "https://picview.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "PicView.app"

  zap trash: [
    "~/Library/Application Support/Ruben2776/PicView",
    "~/Library/Preferences/com.ruben2776.picview.plist",
  ]
end
