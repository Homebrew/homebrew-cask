cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.30"
  sha256 arm:   "b0ddfba5f9e2654e1e20b325284e59ff929d5a85ba239b8deb5ffffb95e57181",
         intel: "9cd3fdaf299443ec80382e8c17466daf0d54328ce7defa1cc4a830d4b6912be7"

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
