cask "dawn" do
  arch arm: "aarch64", intel: "amd64"

  version "0.2.0.587"
  sha256 arm:   "f561ef3ec1d0b0b8b6c7f7f262383babd5e8e9b837b9584be5a7a2fbc37a268d",
         intel: "bbc588c64408eb817f9174d7b1fa9b4ba0851af62f5b555f3a753f3f0b81d6ce"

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
