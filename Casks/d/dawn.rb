cask "dawn" do
  arch arm: "aarch64", intel: "amd64"

  version "0.2.0.556"
  sha256 arm:   "ff3e1edff5368e30a67568d6d02dacffa71fca7e4fde08ddb551b7e07efb33af",
         intel: "3dafef7e8a3b1cd608c157e4be11e3b5328798957649569e0fa3f4e559801a62"

  url "https://cdn.dawn.gg/launcher/builds/#{version}/site/dawn-launcher-#{version}-mac-#{arch}.dmg"
  name "Dawn"
  desc "Minecraft launcher and client"
  homepage "https://dawn.gg/"

  # Only offer a version once both Mac builds are live
  livecheck do
    url "https://cdn.dawn.gg/launcher/site/manifest.json"
    strategy :json do |json|
      platforms = json["installers"]&.map { |installer| installer["platform"] } || []
      next unless (["mac-aarch64", "mac-amd64"] - platforms).empty?

      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  # The launcher updates itself in place, so the app must keep this exact name
  app "Dawn (Feather).app"

  uninstall launchctl: "gg.dawn.launcher.login",
            quit:      "gg.dawn.launcher",
            pkgutil:   "gg.dawn.launcher.pkg"

  # Leaves ~/.dawn alone - it holds your Minecraft worlds and profiles
  zap trash: [
    "/Applications/.dawn-update.lock",
    "~/Library/LaunchAgents/gg.dawn.launcher.login.plist",
    "~/Library/Preferences/gg.dawn.launcher.plist",
    "~/Library/Saved Application State/gg.dawn.launcher.savedState",
  ]
end
