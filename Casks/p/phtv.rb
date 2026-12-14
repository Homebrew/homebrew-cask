cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.13"
  sha256 arm:   "67ef572724e89ae113f8503a593c9d10f5c06346dca93797f8ffff5e91bab8b0",
         intel: "dd1cccc45f6b5514b6ca71ffadb796380d26630421c8107b7e73e17190c30247"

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
