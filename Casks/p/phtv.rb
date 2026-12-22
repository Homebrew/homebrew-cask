cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.20"
  sha256 arm:   "1216fe217966131f534fc2aa2dc9b4f92db7d40dcd44c154899efd71b08b57a9",
         intel: "996d74dbbc9bd67916c2b828aceb87aba8d063574f3dee2e218365ba2cb53ab4"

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
