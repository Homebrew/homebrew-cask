cask "floe" do
  version "0.8.0"
  sha256 "4cffb88b428f2040f8152c4896a353127850fcb144fdfc9928cb5f7a7553343b"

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
