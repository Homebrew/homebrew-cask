cask "atoll" do
  version "3.0.1"
  sha256 "405606984f04e2f103aca760eb0408158fd97b4d0092f71d3d2c933a42035a87"

  url "https://github.com/Ebullioscopic/Atoll/releases/download/v#{version}/Atoll-#{version}.dmg"
  name "Atoll"
  desc "Dynamic Island for the MacBook notch"
  homepage "https://getatoll.app/"

  livecheck do
    url "https://raw.githubusercontent.com/Ebullioscopic/Atoll/refs/heads/main/Updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Atoll.app"

  uninstall quit: "com.Ebullioscopic.Atoll"

  zap trash: [
    "~/Library/Caches/com.Ebullioscopic.Atoll",
    "~/Library/HTTPStorages/com.Ebullioscopic.Atoll",
    "~/Library/Preferences/com.Ebullioscopic.Atoll.plist",
  ]
end
