cask "grid" do
  version "2.0.1"
  sha256 "b9282d7d253cba003d1c3d18e74b550f942426885a0726c206cc341e841d6821"

  url "https://macgrid.app/download/Grid-#{version}.dmg"
  name "Grid"
  desc "Window manager"
  homepage "https://macgrid.app/"

  livecheck do
    url "https://macgrid.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on macos: :ventura

  app "Grid.app"

  uninstall launchctl: "app.macgrid.GridLaunchAtLogin",
            quit:      [
              "app.macgrid.Grid",
              "app.macgrid.GridLaunchAtLogin",
            ]

  zap trash: [
    "~/Library/Application Support/Grid",
    "~/Library/Caches/app.macgrid.Grid",
    "~/Library/Containers/app.macgrid.GridLaunchAtLogin",
    "~/Library/HTTPStorages/app.macgrid.Grid*",
    "~/Library/Preferences/app.macgrid.Grid.plist",
  ]
end
