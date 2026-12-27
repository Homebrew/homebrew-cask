cask "punkto" do
  version "0.2.0"
  sha256 "18a5fac90d1a09f59670272897abf358b34772dce2db71a9b35f925062f4e0f5"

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
