cask "grid" do
  version "2.0"
  sha256 "2ab676c9577184c12051dc999e05fb9829743412c6b42f5755463f8045aa8532"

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
