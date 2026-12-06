cask "hbuilderx" do
  arch arm: ".arm64"

  version "5.38.2026113003"
  sha256 arm:   "adedd7029be61a644a8f1e6f9c095886f83500d11a34ec2fec7a5bffc862042b",
         intel: "38d8be532f412a874fc6ea4535af3bc718e8f75dec14de2bf9790215be8ae444"

  url "https://download1.dcloud.net.cn/download/HBuilderX.#{version}#{arch}.dmg"
  name "HBuilderX"
  desc "HTML editor"
  homepage "https://www.dcloud.io/hbuilderx.html"

  livecheck do
    url "https://download1.dcloud.net.cn/hbuilderx/release.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on :macos

  app "HBuilderX.app"

  uninstall quit: "io.dcloud.HBuilderX"

  zap trash: [
    "~/Library/Application Support/HBuilder X",
    "~/Library/Preferences/io.dcloud.HBuilderX.plist",
  ]
end
