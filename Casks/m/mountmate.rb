cask "mountmate" do
  version "6.12"
  sha256 "acdee8cae2bc7d5ea8bfbff079569b0415e043db09299ef34b4095ba8c9e078a"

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
