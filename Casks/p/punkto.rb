cask "punkto" do
  version "0.2.1"
  sha256 "60a143bc92ca3bdee450abce5bba0d89a10e361a4ee7e52e209a69b0f1ff514b"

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
