cask "excalidrawz" do
  version "3.0.1"
  sha256 "15d40d27cc0f7e354de3079afb9c07010e43ca2168b22d4f0452d73b0865b075"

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
