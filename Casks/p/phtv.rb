cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.11"
  sha256 arm:   "74f1b6015bc2c5144ba98115e3f484678bf91be6730cab5d79902b02ba3e72f1",
         intel: "fc3b0a8f7271cddc8b6adf7983a7661940855c26e830345eda2e32b65d3ee0d7"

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
