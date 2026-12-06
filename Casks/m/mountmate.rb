cask "mountmate" do
  version "6.10"
  sha256 "bd2e3896d688f9e1e4b91436f84f27d8d5622ffca46426b15a6383eb58407f87"

  url "https://github.com/homielab/mountmate/releases/download/v#{version}/MountMate_#{version}.dmg"
  name "MountMate"
  desc "Menubar app to easily manage external drives"
  homepage "https://homielab.com/en/page/mountmate"

  livecheck do
    url "https://mountmate.homielab.com/appcast.xml"
    strategy :sparkle, &:title
  end

  auto_updates true
  depends_on macos: :ventura

  app "MountMate.app"

  zap trash: [
    "~/Library/Caches/com.homielab.mountmate",
    "~/Library/HTTPStorages/com.homielab.mountmate",
    "~/Library/Preferences/com.homielab.mountmate.plist",
  ]
end
