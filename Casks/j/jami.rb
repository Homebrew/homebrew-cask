cask "jami" do
  version "2.43,2026121610"
  sha256 "26c52333c3deb2fa143450548541fbc70e9cb6c93a915e97f0d32424754caa2e"

  url "https://dl.jami.net/mac_osx/jami#{version.csv.second}.dmg"
  name "Jami"
  name "Savoir-faire Linux Ring"
  desc "Decentralised instant messenger and softphone"
  homepage "https://jami.net/"

  livecheck do
    url "https://dl.jami.net/mac_osx/sparkle-ring.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Jami.app"

  zap trash: [
    "~/Library/Application Scripts/cx.ring",
    "~/Library/Application Support/jami",
    "~/Library/Containers/cx.ring",
  ]
end
