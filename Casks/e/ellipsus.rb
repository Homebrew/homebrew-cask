cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "06b8f3a36b39be1c7960f007b6b54a3fefa31f27abbe985b0a13d111f4e5f723",
         intel: "1d7554fb617e5f1109a5d3b4ce95f2ee0c340d2d9a63cfdd767500e329b5dae1"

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
