cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.8"
  sha256 arm:   "1b1a738cccd8b0f23e722032de9af473e0c948da588eec72a7a240fe46d13386",
         intel: "8752b7aad9ccd7498c23e7cdd86aa2fda6b36e3acf7c88f7ba3e2b00d99dcd92"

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
