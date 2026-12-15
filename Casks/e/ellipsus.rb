cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.18"
  sha256 arm:   "6208e5de2e0926e23710197629e9ce83ab31bf674c0d031593de5cd66ec39f71",
         intel: "d6fc9ea4ef8e635aeac8261361c7936aed916bce8b10faef860cb7cf77757045"

  url "https://desktop-releases.ellipsus.com/production/darwin/#{arch}/squirrel/Ellipsus-#{version}-#{arch}.dmg"
  name "Ellipsus"
  desc "Collaborative writing tool"
  homepage "https://ellipsus.com/"

  livecheck do
    url "https://desktop-releases.ellipsus.com/production/darwin/#{arch}/squirrel/RELEASES.json"
    strategy :json do |json|
      json["currentRelease"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Ellipsus.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.ellipsus.app.sfl*",
    "~/Library/Application Support/Ellipsus",
    "~/Library/Caches/com.ellipsus.app",
    "~/Library/Caches/com.ellipsus.app.ShipIt",
    "~/Library/HTTPStorages/com.ellipsus.app",
    "~/Library/Logs/Ellipsus",
    "~/Library/Preferences/com.ellipsus.app.plist",
  ]
end
