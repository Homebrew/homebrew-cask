cask "easyeda-pro" do
  arch arm: "arm64", intel: "x64"

  version "4.1.128"
  sha256 arm:   "b3103de9242227bfe038d2bacdfda02441b8733cc8f7bd4f837217bf49e4c235",
         intel: "1b539b57158c531a370e2bb9aef5159ea2dc87e179fcd1b6c9d319e35c678fcf"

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
    "~/Library/Preferences/com.easyeda.pro.plist",
  ]
end
