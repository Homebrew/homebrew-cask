cask "punkto" do
  version "0.1.2"
  sha256 "6ca49bd3f2533db1869ce189d690ea1a1393338f82fe8a86613c6511b8791dc7"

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
