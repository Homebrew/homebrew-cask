cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.17"
  sha256 arm:   "d5b5cdf205bc32bf091da64b4b91d17492da60e04b65275fd10e1cae41916836",
         intel: "ec2d1f2dd1a452e1800c9371c06c599ad759c00e3127695a3a53b3218676c0af"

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
