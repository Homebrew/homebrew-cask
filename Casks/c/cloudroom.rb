cask "cloudroom" do
  version "184"
  sha256 "640d64180d8782f98833e8a2cc0b77d84911920906f8b7fdd7e2de8b514dda32"

  url "https://github.com/davidondrej/cloudroom/releases/download/gui-v#{version}/Cloudroom-v#{version}-arm64.zip"
  name "Cloudroom"
  desc "Cloud sandboxes for coding agents"
  homepage "https://github.com/davidondrej/cloudroom"

  livecheck do
    url :url
    regex(/^gui[._-]v?(\d+(?:\.\d+)*)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cloudroom.app"

  zap trash: [
    "~/.cloudroom",
    "~/Library/Application Support/Cloudroom",
    "~/Library/Caches/@cloudroomdesktop-updater",
    "~/Library/Caches/dev.cloudroom.gui",
    "~/Library/Caches/dev.cloudroom.gui.ShipIt",
    "~/Library/HTTPStorages/dev.cloudroom.gui",
    "~/Library/LaunchAgents/dev.cloudroom.preview.*.plist",
    "~/Library/Preferences/dev.cloudroom.gui.plist",
    "~/Library/Saved Application State/dev.cloudroom.gui.savedState",
  ]
end
