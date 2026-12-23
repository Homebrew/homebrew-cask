cask "tencent-ugit" do
  arch arm: "arm64", intel: "x64"

  version "5.56.0"
  sha256 arm:   "15f4dd3756fb737a1aaf5242277d9b60dcc051f7eceeb851712181efdee1bed6",
         intel: "04ce04c1cacff6acaf654fcd7ff7051ac73e71e78dde6f69671606d54ce3a664"

  url "https://ugit.qq.com/downloads/ugit_public/UGit-#{arch}-#{version}.dmg"
  name "UGit"
  desc "Tencent Git GUI Client"
  homepage "https://ugit.qq.com/"

  livecheck do
    url "https://ugit.qq.com/changelog.json"
    strategy :json do |json|
      version = json.first&.dig("version")
      version&.delete_prefix("v")
    end
  end

  depends_on :macos

  app "UGit.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.tencent.ugit.sfl*",
    "~/Library/Application Support/UGit",
    "~/Library/Caches/com.tencent.ugit",
    "~/Library/Caches/com.tencent.ugit.ShipIt",
    "~/Library/HTTPStorages/com.tencent.ugit",
    "~/Library/Logs/UGit",
    "~/Library/Preferences/com.tencent.ugit.plist",
  ]
end
