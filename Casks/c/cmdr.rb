cask "cmdr" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.66.0"
  sha256 arm:   "160cc0b15d42f79de8dbef6e00f9caa2f85636c7344e9c00cb750696faa54f5d",
         intel: "98bea41bee37012509ea04629c347e37634ac0e770b538181733a367ab87caff"

  url "https://license.getcmdr.com/download/#{version}/#{arch}"
  name "Cmdr"
  desc "Two-pane file manager"
  homepage "https://getcmdr.com/"

  livecheck do
    url "https://getcmdr.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Cmdr.app"
  binary "#{appdir}/Cmdr.app/Contents/Resources/bin/cmdr"

  zap trash: [
    "~/Library/Application Scripts/com.veszelovszki.cmdr.finder-extension",
    "~/Library/Application Support/com.veszelovszki.cmdr",
    "~/Library/Caches/com.veszelovszki.cmdr",
    "~/Library/Containers/com.veszelovszki.cmdr.finder-extension",
    "~/Library/Logs/com.veszelovszki.cmdr",
    "~/Library/Preferences/com.veszelovszki.cmdr.plist",
    "~/Library/WebKit/com.veszelovszki.cmdr",
  ]
end
