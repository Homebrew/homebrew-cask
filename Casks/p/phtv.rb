cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.15"
  sha256 arm:   "e8191ebd19abf5a6749b3b0784d9fddf7b9385b93f64bfd962b52974c6da41e0",
         intel: "cf4c395a37e3569e342a92165c6e90a1406df9a03f72901a0968adea3dacddd9"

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
