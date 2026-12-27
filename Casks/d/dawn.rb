cask "dawn" do
  arch arm: "aarch64", intel: "amd64"

  version "0.2.0.581"
  sha256 arm:   "7709f8ea43d7a2984413ec9f839cf97c2770a47231fa7135836bc0d8cff13941",
         intel: "9ed7df575bc4ca04b9d2fc8b499638df8377efc62343687945743de3ae25619c"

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
