cask "dawn" do
  arch arm: "aarch64", intel: "amd64"

  version "0.2.0.584"
  sha256 arm:   "3787f4ff5b3370f476cff66ec8bb056facfa404e4060b47adb0e5644ff4f615b",
         intel: "c82f8f6167e3c5bafd129502f3291676033b03f8d70f3d9e7e84bb190582aca0"

  url "https://cdn.dawn.gg/launcher/builds/#{version}/site/dawn-launcher-#{version}-mac-#{arch}.dmg"
  name "Dawn"
  desc "Minecraft launcher and client"
  homepage "https://dawn.gg/"

  livecheck do
    url "https://cdn.dawn.gg/launcher/site/manifest.json"
    strategy :json do |json|
      next unless json["installers"]&.any? { |installer| installer["platform"] == "mac-#{arch}" }

      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Dawn (Feather).app"

  uninstall launchctl: "gg.dawn.launcher.login",
            quit:      "gg.dawn.launcher",
            pkgutil:   "gg.dawn.launcher.pkg"

  zap trash: [
        "/Applications/.dawn-update.lock",
        "~/Library/LaunchAgents/gg.dawn.launcher.login.plist",
        "~/Library/Preferences/gg.dawn.launcher.plist",
        "~/Library/Saved Application State/gg.dawn.launcher.savedState",
      ],
      rmdir: "~/.dawn"
end
