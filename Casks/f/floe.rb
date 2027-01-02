cask "floe" do
  version "0.9.0"
  sha256 "1f608fddeafecc3683d1ace9579c6771c30321b43b71ccb88d16e2253ff2db33"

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
