cask "ellipsus" do
  arch arm: "arm64", intel: "x64"

  version "0.1.15"
  sha256 arm:   "73fa5419401f2a6408d9bebc38773ca5f0314f872e08149aa4790b4a8f550c09",
         intel: "6fe6841f2d85a4a84381f71f3b6289b9e15ffb5ab1413edbb8b664db2297c65a"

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
