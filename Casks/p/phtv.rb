cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.12"
  sha256 arm:   "abc603a881be762c94ca0dcf9dd84011393a7a86c01f4849ee8760b62903adb9",
         intel: "e17dae091e8d14aa2cfe006740975a21afb87c4c76e0a2c3b6ab35f4878a6007"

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
