cask "floe" do
  version "0.7.0"
  sha256 "350fa057ca8f1040ff36abbd1db58a9263704e381b3183640ecb4fb6339ed23d"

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
