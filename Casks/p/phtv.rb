cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.19"
  sha256 arm:   "186f5d625b027f18059f79230231cb1c4a44e08e7ff271371e97ea6f59f0c1bf",
         intel: "25276506d07424bef77f75b74e96e27c76e737bae7ea30e1a21ea294441df5f4"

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
