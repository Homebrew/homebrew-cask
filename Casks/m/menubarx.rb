cask "menubarx" do
  version "1.7.8"
  sha256 "ff1b4f7454ba643e9c06d10accd0f1e8ff6c5aef23b971c9f6206faf017a7b5b"

  url "https://menubarx-1251679148.file.myqcloud.com/download/MenubarX-#{version}.dmg"
  name "MenubarX"
  desc "Menu bar browser"
  homepage "https://menubarx.app/"

  livecheck do
    url "https://menubarx.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "MenubarX.app"

  zap trash: [
    "~/Library/Application Scripts/com.app.menubarx",
    "~/Library/Application Scripts/com.app.menubarx-helper",
    "~/Library/Containers/com.app.menubarx",
    "~/Library/Containers/com.app.menubarx-helper",
  ]
end
