cask "pi-roam" do
  version "1.12.0,202612251826"
  sha256 "bcc2e521681e734f4c99288e4ab2f7146f2901696ccc3411885538df3d10d1c2"

  url "https://dl.earendil.com/pi-roam-mac/stable/files/Pi-Roam-#{version.csv.second}.dmg"
  name "Pi Roam"
  desc "Shared workspace for AI agents"
  homepage "https://pi.dev/roam"

  livecheck do
    url "https://dl.earendil.com/pi-roam-mac/stable/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Pi Roam.app"

  uninstall quit: "com.earendil.pi-roam"

  zap trash: [
        "~/Library/Application Support/Pi/pis",
        "~/Library/Application Support/Pi/runtime",
        "~/Library/Application Support/Pi/uploads",
        "~/Library/Caches/com.earendil.pi-roam",
        "~/Library/Caches/Pi",
        "~/Library/HTTPStorages/com.earendil.pi-roam",
        "~/Library/Logs/Pi/pis",
        "~/Library/Preferences/com.earendil.pi-roam.plist",
        "~/Library/WebKit/com.earendil.pi-roam",
      ],
      rmdir: [
        "~/Library/Application Support/Pi",
        "~/Library/Logs/Pi",
      ]
end
