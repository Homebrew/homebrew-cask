cask "mailmaster" do
  version "5.7.5.1552"
  sha256 "2d4ce0475fd477d24862c32c8b596a03687e0caf86fc105687eac1c7d1ab5e92"

  url "https://res.126.net/dl/client/macmail/dashi/mail#{version.major}.dmg",
      user_agent: :fake
  name "NetEase Mail Master"
  name "网易邮箱大师"
  desc "Email client"
  homepage "https://dashi.163.com/"

  livecheck do
    url :url
    strategy :extract_plist do |items|
      item = items["com.netease.macmail"]
      next if item.blank?

      "#{item.short_version}.#{item.version}"
    end
  end

  auto_updates true
  depends_on :macos

  app "MailMaster.app"

  uninstall quit: "com.netease.macmail"

  zap trash: [
    "~/Library/Application Scripts/com.netease.macmail",
    "~/Library/Application Scripts/com.netease.macmail-launcher",
    "~/Library/Application Scripts/group.com.netease.macmail",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.netease.macmail-launcher.sfl*",
    "~/Library/Containers/com.netease.macmail",
    "~/Library/Containers/com.netease.macmail-launcher",
    "~/Library/Group Containers/group.com.netease.macmail",
    "~/Library/Preferences/com.netease.macmail.plist",
    "~/Library/Saved Application State/com.netease.macmail.savedState",
  ]
end
