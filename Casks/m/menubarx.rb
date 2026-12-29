cask "menubarx" do
  version "1.7.7"
  sha256 "b6b9ef8107475f26e3b161a85087b4544a7b7f1a56eded60a25f6c848a548515"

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
