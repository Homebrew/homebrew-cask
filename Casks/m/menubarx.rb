cask "menubarx" do
  version "1.7.9"
  sha256 "3a7e84a4b340790704f59e9a82bc002f418a5c9824a247142df26903a2c29cfa"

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
