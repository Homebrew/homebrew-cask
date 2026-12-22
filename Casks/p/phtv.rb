cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.21"
  sha256 arm:   "ca60cfadeb1dd99dc9b725e283fbd254e96b20a00ae2eb0fabe53bef67439752",
         intel: "741ebc390e68e8e67d45a2df9c72a730384ef953b9698880230ffde5436a5c1a"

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
