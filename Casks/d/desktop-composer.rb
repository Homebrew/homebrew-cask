cask "desktop-composer" do
  version "1.3"
  sha256 "f22f0fcfa4a3738181d96db6ac7b42973f78d97bf760e6013cc49d1d6ca52360"

  url "https://www.apptorium.com/public/products/desktop-composer/releases/DesktopComposer-#{version}.zip"
  name "Desktop Composer"
  desc "Appearance manager for the system and individual applications"
  homepage "https://www.apptorium.com/desktop-composer"

  livecheck do
    url "https://www.apptorium.com/updates/desktop-composer"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Desktop Composer.app"

  uninstall quit: "com.apptorium.DesktopComposer"

  zap trash: [
    "~/Library/Application Support/com.apptorium.DesktopComposer",
    "~/Library/Application Support/Desktop Composer",
    "~/Library/Caches/CloudKit/com.apptorium.DesktopComposer",
    "~/Library/Caches/com.apptorium.DesktopComposer",
    "~/Library/HTTPStorages/com.apptorium.DesktopComposer",
    "~/Library/HTTPStorages/com.apptorium.DesktopComposer.binarycookies",
    "~/Library/Preferences/com.apptorium.DesktopComposer.plist",
  ]
end
