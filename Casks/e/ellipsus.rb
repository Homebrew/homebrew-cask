cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.16"
  sha256 arm:   "0968b62a1c9c7628ddd5d18c0a13f088f86bfde880f5033862ae47922b0be2a4",
         intel: "f6c94808b1ea6c4aa4d54728c6c450345de31fcafe6b6b913ae8c7b36813fd1a"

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
