cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.25"
  sha256 arm:   "8a6407d9d9b1cba577f4f4b9b2964a38d833d8c86175f06d9f73e4a86fbf3c98",
         intel: "24eeefe1040a7a11d04275a95a09859ff1610edf1dd6f9469a79f3f12b1a0864"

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
