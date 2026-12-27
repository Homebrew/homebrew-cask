cask "easyeda-pro" do
  arch arm: "arm64", intel: "x64"

  version "4.1.140"
  sha256 arm:   "26b020f8c7e36124bd87a485b0da0eb634bc4cd816167d26530a3cb5644590d1",
         intel: "9bad95e79689af522d780dc78fa08312fb61106db51a7b75c4dfc336e3c2b178"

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
