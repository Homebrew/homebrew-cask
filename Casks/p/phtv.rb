cask "phtv" do
  arch arm: "arm64", intel: "intel"

  version "3.7.10"
  sha256 arm:   "22e1bf8ce6a59f136b2c8f426ed2aa648d2cc3e1ee0d856ca93e2f61896366dc",
         intel: "312903d1bf216a746a96d0763ec2c78862d175ecce38410fee791a1f30f6b84e"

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
