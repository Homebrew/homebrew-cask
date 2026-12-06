cask "zipic" do
  version "1.10.11"
  sha256 "6e2df6df73c76eb009ebf2863b8d2782bab0b973896a995ffcea494686e7da20"

  url "https://releases.5km.tech/zipic/Zipic%20#{version}.dmg?r=2"
  name "Zipic"
  desc "Image compression tool"
  homepage "https://zipic.app/"

  livecheck do
    url "https://releases.5km.tech/zipic/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Zipic.app"

  zap trash: [
    "~/Library/Application Support/studio.5km.zipic",
    "~/Library/Application Support/zipic",
    "~/Library/Caches/studio.5km.zipic",
    "~/Library/HTTPStorages/studio.5km.zipic",
    "~/Library/Preferences/studio.5km.zipic.plist",
    "~/Library/Saved Application State/studio.5km.zipic.savedState",
    "~/Library/zipic",
  ]
end
