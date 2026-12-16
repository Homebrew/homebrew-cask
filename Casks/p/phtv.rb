cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.16"
  sha256 arm:   "fa90bb7b9669120bb71576e6df44048ca51b7895c068c06fd6041528216f37a9",
         intel: "2180ab9e2978500e8414ce3a2cb4d96e9ab315abb0a9e14571f7eef9ab3003e7"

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
