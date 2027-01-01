cask "floodtide" do
  version "1.7.2"
  sha256 "4197af2515b8fed5c1bbddecb6424a9623590df761cd058806f364e309663879"

  url "https://bhopstudio.com/floodtide/downloads/Floodtide-#{version}.dmg"
  name "Floodtide"
  desc "Find and install updates for installed applications"
  homepage "https://bhopstudio.com/floodtide"

  livecheck do
    url "https://bhopstudio.com/floodtide/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Floodtide.app"

  uninstall launchctl: "com.getfloodtide.floodtide.installer.service",
            quit:      "com.getfloodtide.floodtide",
            pkgutil:   "com.getfloodtide.floodtide.installer.pkg"

  zap trash: [
    "~/Library/Application Support/Floodtide",
    "~/Library/Caches/com.getfloodtide.floodtide",
    "~/Library/HTTPStorages/com.getfloodtide.floodtide",
    "~/Library/HTTPStorages/com.getfloodtide.floodtide.binarycookies",
    "~/Library/Preferences/com.getfloodtide.floodtide.plist",
  ]
end
