cask "excalidrawz" do
  version "3.1.1"
  sha256 "ff021d4429a7fd40eb52077128adaeedbed9cd3b2cfb44352e13cfc268e333c9"

  url "https://github.com/chocoford/ExcalidrawZ/releases/download/v#{version.csv.first}/ExcalidrawZ.#{version}.dmg"
  name "ExcalidrawZ"
  desc "Excalidraw client"
  homepage "https://excalidrawz.chocoford.com/"

  livecheck do
    url "https://excalidrawz.chocoford.com/downloads/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "ExcalidrawZ.app"

  uninstall quit: "com.chocoford.excalidraw"

  zap trash: [
    "~/Library/Application Scripts/com.chocoford.excalidraw",
    "~/Library/Application Scripts/group.com.chocoford.excalidraw",
    "~/Library/Containers/com.chocoford.excalidraw",
    "~/Library/Group Containers/group.com.chocoford.excalidraw",
  ]
end
