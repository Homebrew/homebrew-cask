cask "floe" do
  version "0.6.1"
  sha256 "3b188cedc30f57e1603ad60e660850d4ddef336ddf5577f7fc30cd1902e3c5a0"

  url "https://github.com/thaw-app/floe-updates/releases/download/#{version}/Floe_#{version}.zip"
  name "Floe"
  desc "Application launcher and command palette"
  homepage "https://www.getthaw.app/floe"

  livecheck do
    url "https://updates.thaw.run/floe/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Floe.app"

  uninstall quit: "org.thaw.floe"

  zap trash: [
    "~/Library/Application Support/Floe",
    "~/Library/Caches/Floe",
    "~/Library/HTTPStorages/com.thaw.floe",
    "~/Library/HTTPStorages/Floe",
    "~/Library/HTTPStorages/org.thaw.floe",
    "~/Library/Logs/Floe",
    "~/Library/Preferences/org.thaw.floe.plist",
    "~/Library/WebKit/org.thaw.floe",
  ]
end
