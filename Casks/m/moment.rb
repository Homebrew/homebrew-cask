cask "moment" do
  version "2.0.1,162"
  sha256 "9207980df7151828f6ff50336507dae72d98e18676191a503423948d065fe4ba"

  url "https://fireball.studio/api/release_manager/downloads/studio.fireball.moment/#{version.csv.second}.zip"
  name "Moment"
  desc "Countdown app"
  homepage "https://fireball.studio/moment"

  livecheck do
    url "https://fireball.studio/api/release_manager/studio.fireball.moment.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Moment.app"

  zap trash: [
    "~/Library/Application Scripts/*.studio.fireball.moment",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/studio.fireball.moment.sfl*",
    "~/Library/Application Support/Moment",
    "~/Library/Caches/studio.fireball.moment",
    "~/Library/Group Containers/*.studio.fireball.moment",
    "~/Library/HTTPStorages/studio.fireball.moment",
    "~/Library/Preferences/studio.fireball.moment.plist",
  ]
end
