cask "dawn" do
  arch arm: "aarch64", intel: "amd64"

  version "0.2.0.585"
  sha256 arm:   "334a350826d3c04d9e03ba139a4e46acbcca41db8986970aee3b5d8c0b3056ce",
         intel: "1d4f622760a7fa805f90c265280ccbd174d2bd4663cd48494164cf3dca0f638a"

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
