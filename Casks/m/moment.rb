cask "moment" do
  version "2.0,161"
  sha256 "59cdd5f790d556f837188ec097e0db296c2a7d7884929a6adcf93372e9329287"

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
