cask "fl-studio" do
  version "26.2.2.5735"
  sha256 "055beb25da97d25587c11d6c2cc89e36af91aac959354e8ef0a9b230be8ab3ed"

  url "https://install.image-line.com/flstudio/flstudio_mac_#{version}.dmg"
  name "FL Studio"
  desc "Digital audio production application"
  homepage "https://www.image-line.com/fl-studio/"

  livecheck do
    url "https://support.image-line.com/redirect/flstudio_mac_installer"
    strategy :header_match
  end

  depends_on :macos

  pkg "Install FL Studio.pkg"

  uninstall launchctl: "com.image-line.flc-install-helper-socket",
            pkgutil:   [
              "com.image-line.fl-cloud-plugins.app",
              "com.image-line.fl-cloud-plugins.launchDaemon",
              "com.Image-Line.pkg.#{version.major}ONLINE",
              "com.Image-Line.pkg.flcloud.plugins",
            ],
            delete:    "/Applications/FL Cloud Plugins.app"

  zap trash: [
    "~/Library/Caches/com.image-line.flstudio",
    "~/Library/HTTPStorages/com.image-line.flstudio",
    "~/Library/Preferences/com.image-line.flstudio.plist",
    "~/Library/Saved Application State/com.image-line.flstudio.savedState",
    "~/Library/WebKit/com.image-line.flstudio",
  ]
end
