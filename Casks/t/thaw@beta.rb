cask "thaw@beta" do
  version "3.1.0-rc.2"
  sha256 "921af8ae4bf238d451ad4431c82388a135d9c6816a6099cfbe5559604780b4f1"

  url "https://github.com/thaw-app/Thaw/releases/download/#{version}/Thaw_#{version}.zip"
  name "Thaw"
  desc "Menu bar manager"
  homepage "https://www.getthaw.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:beta|rc)[._-]?\d+(?:\.\d+)*)?)$/i)
  end

  auto_updates true
  conflicts_with cask: "thaw"
  depends_on macos: :golden_gate

  app "Thaw.app"

  uninstall quit: [
    "com.stonerl.Thaw",
    "com.stonerl.Thaw.MenuBarItemService",
  ]

  zap trash: [
    "~/Library/Application Scripts/com.stonerl.Thaw.ThawControls",
    "~/Library/Application Support/com.stonerl.Thaw",
    "~/Library/Application Support/Thaw",
    "~/Library/Caches/com.stonerl.Thaw",
    "~/Library/Containers/com.stonerl.Thaw.ThawControls",
    "~/Library/HTTPStorages/com.stonerl.Thaw",
    "~/Library/Preferences/com.stonerl.Thaw.plist",
    "~/Library/WebKit/com.stonerl.Thaw",
  ]
end
