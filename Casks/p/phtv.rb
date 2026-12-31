cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.28"
  sha256 arm:   "c85f24fa5cce83005bf6ada7fdc65e8767aea49b4f1285a39f6b56a41578f3bd",
         intel: "e2768159f78eff67271bf107ddc601e18973dd903441991f9a352407dc8a83bc"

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
