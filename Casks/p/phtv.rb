cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.24"
  sha256 arm:   "5988a894eb4939ee99f4d2be9ce39e634364c003ace81323c4e0965a499c0663",
         intel: "d2fafb7e9f7efc1e0aab926503404b071153197a1b6684f2f34b5c98d61d4c3a"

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
