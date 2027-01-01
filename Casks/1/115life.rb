cask "115life" do
  arch arm: "arm64", intel: "intel"

  version "37.3.3"
  sha256 arm:   "22fa2e39ae53eeb608e674dbd89d204b4b374037d2f8cd8ac7a0fd125d3f463e",
         intel: "a7c7675c3062527f898c8023eb9ea32040a378b5e8bdd6cabfc1451dc0fd63ff"

  url "https://down.115.com/client/115pc/mac/115Life_#{version}_#{arch}.dmg"
  name "115 Life"
  name "115生活"
  desc "Client for the 115 cloud storage service"
  homepage "https://115.com/product_cloud?service=pc"

  livecheck do
    url "https://appversion.115.com/1/web/26.0/api/getMultiVer?clients=115Life_macOS_Arm"
    strategy :json do |json|
      json.dig("data", "115Life_macOS_Arm", "version_code")
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "115生活.app"

  zap trash: [
    "~/Library/Application Scripts/com.115.life.mac.UploadQuickAction",
    "~/Library/Caches/com.115.life.mac",
    "~/Library/Containers/com.115.life.mac.UploadQuickAction",
    "~/Library/HTTPStorages/com.115.life.mac*",
    "~/Library/Preferences/com.115.life.mac.plist",
    "~/Library/WebKit/com.115.life.mac",
  ]
end
