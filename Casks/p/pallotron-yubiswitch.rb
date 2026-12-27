cask "pallotron-yubiswitch" do
  version "0.20"
  sha256 "f1858f4b69e7b71b00bf8b7a9a69c8f01b0bd48243b793d82b4e3f77495cd4ae"

  url "https://github.com/pallotron/yubiswitch/releases/download/v#{version}/yubiswitch_#{version}.dmg"
  name "Yubiswitch"
  desc "Status bar application to enable/disable Yubikey Nano"
  homepage "https://github.com/pallotron/yubiswitch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "yubiswitch.app"

  uninstall quit: "com.pallotron.yubiswitch"

  zap trash: [
    "/Library/LaunchDaemons/com.pallotron.yubiswitch.helper.plist",
    "/Library/PrivilegedHelperTools/com.pallotron.yubiswitch.helper",
    "~/Library/Preferences/com.pallotron.yubiswitch.plist",
  ]
end
