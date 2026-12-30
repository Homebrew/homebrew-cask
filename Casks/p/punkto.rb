cask "punkto" do
  version "0.2.2"
  sha256 "6b6313c2f1a3d132f3fc09bf69b2064ceeab03abf3bb8382847d2f215b97962c"

  url "https://github.com/thaw-app/Thaw/releases/download/punkto-#{version}/Punkto.dmg"
  name "Punkto"
  desc "Menu bar item hider"
  homepage "https://www.getthaw.app/punkto"

  livecheck do
    url :url
    regex(/^punkto[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "Punkto.app"

  uninstall quit: "org.thaw.punkto"

  zap trash: [
    "~/Library/Application Support/Punkto",
    "~/Library/Caches/org.thaw.punkto",
    "~/Library/HTTPStorages/org.thaw.punkto",
    "~/Library/Preferences/org.thaw.punkto.engine.plist",
    "~/Library/Preferences/org.thaw.punkto.plist",
  ]
end
