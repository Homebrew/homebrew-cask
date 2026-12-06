cask "picview" do
  arch arm: "arm64", intel: "x64"

  version "5.3.0"
  sha256 arm:   "ba23c8b222a69622fc70f4e6d8f6c82e1a13fb5f643bb93dfddcfa798eb16e90",
         intel: "bf787b1a65daff17e67dae60ad4dea147eb048e672734cfdfcb6794011e1b8af"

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
