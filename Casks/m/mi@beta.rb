cask "mi@beta" do
  version "3.10.2"
  sha256 "512488d1dd4ff36f7173bc212234321e31ada92ec6705f2c45986ddf9ebc98e8"

  url "https://www.mimikaki.net/download/mi#{version}.dmg"
  name "mi"
  desc "Text editor"
  homepage "https://www.mimikaki.net/download/beta.html"

  livecheck do
    url "https://www.mimikaki.net/download/appcast_beta.xml"
    strategy :sparkle, &:short_version
  end

  conflicts_with cask: "mi"
  depends_on :macos

  app "mi.app"

  zap trash: [
    "~/Library/Application Support/mi3",
    "~/Library/Caches/net.mimikaki.mi",
    "~/Library/HTTPStorages/net.mimikaki.mi",
    "~/Library/Preferences/net.mimikaki.mi.plist",
  ]
end
