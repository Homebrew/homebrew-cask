cask "stablebar" do
  version "0.26.0"
  sha256 "106931ee5fe0d64a7b990ef950e029c7c60736cab98f99eabd7c20ccce1cb7c5"

  url "https://github.com/stablebox/StableBar/releases/download/v#{version}/StableBar.dmg"
  name "StableBar"
  desc "Configurable menu bar"
  homepage "https://stablebar.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "StableBar.app"

  uninstall quit: "org.stablebar.app"

  zap trash: [
    "~/Library/Application Support/StableBar",
    "~/Library/Caches/org.stablebar.app",
    "~/Library/Caches/org.stablebar.app.sparkle",
    "~/Library/Caches/StableBar",
    "~/Library/HTTPStorages/org.stablebar.app",
    "~/Library/HTTPStorages/org.stablebar.app.binarycookies",
    "~/Library/Preferences/org.stablebar.app.plist",
  ]
end
