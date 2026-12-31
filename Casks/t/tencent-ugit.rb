cask "tencent-ugit" do
  arch arm: "arm64", intel: "x64"

  version "5.57.0"
  sha256 arm:   "1870d7477e2455bbef0bf89c80d77becde847bfbd20376b0ca86539abd366dee",
         intel: "c68f58040a64a6308d182aefe65c736f6d783763636b4af0f9979b8bad4d97f9"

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
