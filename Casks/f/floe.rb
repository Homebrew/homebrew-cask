cask "floe" do
  version "0.6.1"
  sha256 "1d234f4ff686c391a83f780128d151c824e4809d35f9cb0f2eeb85ba6ed99897"

  url "https://github.com/thaw-app/Floe/releases/download/#{version}/Floe.dmg"
  name "Floe"
  desc "Application launcher and command palette"
  homepage "https://www.getthaw.app/floe"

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
    "~/Library/Preferences/org.thaw.floe.plist",
    "~/Library/WebKit/org.thaw.floe",
  ]
end
