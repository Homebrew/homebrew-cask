cask "easyeda-pro" do
  arch arm: "arm64", intel: "x64"

  version "4.1.148"
  sha256 arm:   "28cb3ba638dce203be240866e9ea713c33ba8e5f6e6474731411dd57ae49b8ea",
         intel: "85c22ee9cbfdbe188c3ac82804b619281ef197d3ec78951800d454be9d556ef6"

  url "https://image.easyeda.com/files/easyeda-pro-mac-#{arch}-#{version}.zip"
  name "EasyEDA Pro"
  desc "PCB and schematic design tool"
  homepage "https://pro.easyeda.com/"

  livecheck do
    url "https://easyeda.com/page/download"
    regex(/href=.*?easyeda[._-]pro[._-]mac[._-]#{arch}[._-]v?(\d+(?:\.\d+)+)\.zip/i)
  end

  depends_on :macos
  container nested: "EasyEDA-Pro.dmg"

  app "EasyEDA-Pro.app"
  binary "#{appdir}/EasyEDA-Pro.app/Contents/MacOS/EasyEDA-Pro", target: "easyeda-pro"

  uninstall quit: "com.easyeda.pro"

  zap trash: [
    "~/.config/EasyEDA-Pro",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.easyeda.pro.sfl*",
    "~/Library/Preferences/com.easyeda.pro.plist",
  ]
end
