cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.23"
  sha256 arm:   "f96fe08bf716d1e36e438d50c1ed3786eb792d7673b1eb7f0fd63dbd7fb83fc1",
         intel: "1d76a6e0bdab2e2aa9ee416ada0e1ff6f2991d5885fcf39461076d846a46a6cf"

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
