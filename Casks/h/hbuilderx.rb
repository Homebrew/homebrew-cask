cask "hbuilderx" do
  arch arm: ".arm64"

  version "5.39.2026120809"
  sha256 arm:   "39b33ebfe99a396389a8fd7ca1dd59ea14897b05c7a50a30c3c5534c96d9d3d1",
         intel: "1cb811586eda6cbeccaba8deb3979476721d7be6745d0fe4ac8f9909c1f7edca"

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
