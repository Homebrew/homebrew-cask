cask "customshortcuts" do
  version "2.0.1"
  sha256 "6877492a194b0f19512f38dc9ec478fbd2f4e46401422bd61610b355f6aaacf3"

  url "https://www.houdah.com/customShortcuts/download_assets/CustomShortcuts_#{version}.dmg"
  name "CustomShortcuts"
  desc "Customise menu item keyboard shortcuts"
  homepage "https://www.houdah.com/customShortcuts/"

  livecheck do
    url "https://www.houdah.com/customShortcuts/download.html"
    regex(/href=.*?CustomShortcuts_(\d+(?:\.\d+)+)\.dmg/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "CustomShortcuts.app"

  zap trash: [
    "~/Library/Application Support/com.houdah.CustomShortcuts",
    "~/Library/Caches/com.houdah.CustomShortcuts",
    "~/Library/HTTPStorages/com.houdah.CustomShortcuts",
    "~/Library/Preferences/com.houdah.CustomShortcuts.plist",
  ]
end
