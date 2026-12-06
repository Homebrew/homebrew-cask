cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.9"
  sha256 arm:   "a7eb10d8827069d98f539e08c33c27dee3b142cc3bd1d6a2bab1a0e8f2ea4043",
         intel: "e65a0b331b5bb8ea9f2c8ef6f3ad3b52ad4275af198309f33ad80c30d2032787"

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
