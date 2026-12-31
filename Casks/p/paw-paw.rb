cask "paw-paw" do
  version "0.9.13,79"
  sha256 "eea586e7cdaf0f350f04660dab18ce0385b3df56e16d5b9ab5804d5b263b1027"

  url "https://cdn.paw-paw.pet/releases/Paw-Paw-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Paw-Paw"
  desc "Desktop pet that taps along as you type and click"
  homepage "https://paw-paw.pet/"

  livecheck do
    url "https://cdn.paw-paw.pet/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel == "bundle-move" }&.nice_version
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Paw-Paw.app"

  zap trash: [
    "~/Library/Application Support/PawPaw",
    "~/Library/Caches/com.pawpaw.app",
    "~/Library/Caches/pet.pawpaw.mac",
    "~/Library/HTTPStorages/com.pawpaw.app",
    "~/Library/HTTPStorages/pet.pawpaw.mac",
    "~/Library/Preferences/com.pawpaw.app.plist",
    "~/Library/Preferences/pet.pawpaw.mac.plist",
    "~/Library/Saved Application State/com.pawpaw.app.savedState",
    "~/Library/Saved Application State/pet.pawpaw.mac.savedState",
  ]
end
