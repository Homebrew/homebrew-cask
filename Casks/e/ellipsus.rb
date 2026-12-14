cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.17"
  sha256 arm:   "8a334b49689178f27027d1eb75ce69e0b63b9af99899a19a14f59f43a5701743",
         intel: "4b0fe2946b0d47081c4161b17150ad33ac59e7e23d4acf870da0b4f26603b7aa"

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
