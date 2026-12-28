cask "holeberry" do
  version "1.6.0"
  sha256 "1abbc2f7d3b5049bbfb42f2ea7f09f22847636111a3fe935f2cad454526bfb26"

  url "https://github.com/pedrovieira/Holeberry/releases/download/v#{version}/Holeberry-#{version}.dmg"
  name "Holeberry"
  desc "Menu bar app to monitor and control Pi-hole instances"
  homepage "https://github.com/pedrovieira/Holeberry"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Holeberry.app"

  uninstall quit: "me.pedrovieira.holeberry"

  zap trash: [
    "~/Library/Application Scripts/group.me.pedrovieira.holeberry",
    "~/Library/Application Scripts/me.pedrovieira.holeberry.widgets",
    "~/Library/Caches/me.pedrovieira.holeberry",
    "~/Library/Containers/me.pedrovieira.holeberry.widgets",
    "~/Library/Group Containers/group.me.pedrovieira.holeberry",
    "~/Library/HTTPStorages/me.pedrovieira.holeberry",
    "~/Library/Preferences/me.pedrovieira.holeberry.plist",
  ]
end
