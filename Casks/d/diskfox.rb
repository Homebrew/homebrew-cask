cask "diskfox" do
  version "1.4.14"
  sha256 "383daa553ed42c5aa630751be6988e870759ea25af13f246d0817bf4e40db645"

  url "https://diskfox.app/downloads/DiskFox-#{version}.dmg"
  name "DiskFox"
  desc "Disk space analyser that tracks what grew and when"
  homepage "https://diskfox.app/"

  livecheck do
    url "https://diskfox.app/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "DiskFox.app"

  uninstall launchctl: "app.diskfox.DiskFox.helper",
            quit:      "app.diskfox.DiskFox"

  zap trash: [
    "~/Library/Application Support/DiskFox",
    "~/Library/Caches/app.diskfox.DiskFox",
    "~/Library/HTTPStorages/app.diskfox.DiskFox",
    "~/Library/Preferences/app.diskfox.DiskFox.plist",
  ]
end
