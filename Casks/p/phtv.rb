cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.27"
  sha256 arm:   "4050757a8faaeebd4832120e86795fe991b5610bd0205d2ad8ab551fa8da4105",
         intel: "48ccafd5f9c2714f6fc538fe069d97be51e6a2193bfe7b0fc70189704f1f6bea"

  url "https://github.com/PhamHungTien/PHTV/releases/download/v#{version}/PHTV-#{version}-#{arch}.dmg"
  name "PHTV"
  name "Precision Hybrid Typing Vietnamese"
  desc "Vietnamese input method"
  homepage "https://phamhungtien.com/PHTV/"

  auto_updates true
  depends_on macos: :sonoma

  app "PHTV.app"

  uninstall quit: "com.phamhungtien.phtv"

  zap trash: [
    "~/Library/Application Support/PHTV",
    "~/Library/Caches/com.phamhungtien.phtv",
    "~/Library/HTTPStorages/com.phamhungtien.phtv",
    "~/Library/Logs/PHTV",
    "~/Library/Preferences/com.phamhungtien.phtv.plist",
  ]
end
