cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.29"
  sha256 arm:   "04d0f81aaeec7e098e0044ec138c4912e4766bcf21c2cce06663ca239bf23cc8",
         intel: "7ad538e46e43c6b1a63aa6d81ee5bb2c523be97c66c3126c56f1ae71dabb06b0"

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
