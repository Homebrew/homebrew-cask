cask "timemator" do
  version "3.5.0"
  sha256 "e5a1b2a13134cb788399eca10303ab30e92dac3bb84ef6477a4bb6ae32b66ce5"

  url "https://timemator.s3.amazonaws.com/releases/Timemator_#{version}.dmg"
  name "Timemator"
  desc "Automatic time-tracking application"
  homepage "https://timemator.com/"

  livecheck do
    url "https://timemator.com/assets/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "Timemator.app"

  uninstall quit:   "com.catforce.timemator.macos",
            signal: ["TERM", "com.catforce.timemator.macos"]

  zap trash: [
    "~/Library/Application Scripts/com.catforce.timemator.macos.TimematorWidgets",
    "~/Library/Application Scripts/group.catforce.timemator",
    "~/Library/Application Scripts/UZ3GNZNN2A.com.catforce.timemator.group",
    "~/Library/Application Support/com.catforce.timemator.macos",
    "~/Library/Application Support/Timemator",
    "~/Library/Caches/com.catforce.timemator.macos",
    "~/Library/Containers/com.catforce.timemator.macos.TimematorWidgets",
    "~/Library/Group Containers/group.catforce.timemator",
    "~/Library/Group Containers/UZ3GNZNN2A.com.catforce.timemator.group",
    "~/Library/HTTPStorages/com.catforce.timemator.macos*",
    "~/Library/Preferences/com.catforce.timemator.macos.plist",
  ]
end
