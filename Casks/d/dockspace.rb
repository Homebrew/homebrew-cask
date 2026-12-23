cask "dockspace" do
  version "1.0"
  sha256 "62b70f767308b5a701b1fbd7767efc0198c9426c9a59746734f5a2ab4034a286"

  url "https://s4.getdockspace.app/releases/Dockspace-#{version}.zip"
  name "Dockspace"
  desc "Widgets for your dock"
  homepage "https://getdockspace.app/"

  livecheck do
    url "https://s4.getdockspace.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Dockspace.app"

  uninstall quit: "getdockspace.app"

  zap trash: [
    "~/Library/Application Support/Dockspace",
    "~/Library/Caches/Dockspace",
    "~/Library/Caches/getdockspace.app",
    "~/Library/HTTPStorages/getdockspace.app",
    "~/Library/Preferences/getdockspace.app.plist",
  ]
end
