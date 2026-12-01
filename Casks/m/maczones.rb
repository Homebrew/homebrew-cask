cask "maczones" do
  version "1.4.0"
  sha256 "7c826a15b680d66e1f107ced5d91c9bfacf8f932d1f6bb00b08d8542e1002ab0"

  url "https://maczones.app/downloads/MacZones-#{version}.dmg"
  name "MacZones"
  desc "Window manager with custom zones"
  homepage "https://maczones.app/"

  livecheck do
    url "https://maczones.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "MacZones.app"

  zap trash: [
    "~/Library/Application Support/MacZones",
    "~/Library/Caches/com.jolleyapp.maczones",
    "~/Library/HTTPStorages/com.jolleyapp.maczones",
    "~/Library/Preferences/com.jolleyapp.maczones.plist",
  ]
end
