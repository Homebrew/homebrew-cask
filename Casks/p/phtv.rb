cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.18"
  sha256 arm:   "a61e9af5a5c328bd8072d29eb724ed506c926cf76c40b2deef1ebea226d60938",
         intel: "0034ac20d95881927f47a1a8e527b0b756c86b325c2a81ff6a59ff670f00a8a9"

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
