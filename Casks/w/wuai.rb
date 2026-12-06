cask "wuai" do
  version "0.1.46"
  sha256 "1133fcdc355fc520be3cd9a97d2c842002bb9ecc68bba55871c8ba162dac0705"

  url "https://releases.wuai.app/mac/#{version}/Wuai-#{version}-arm64.dmg"
  name "Wuai"
  desc "Captions and translates the videos you watch in real time, on device"
  homepage "https://wuai.app/"

  livecheck do
    url "https://releases.wuai.app/mac/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wuai.app"

  zap trash: [
    "~/Library/Application Support/Snagway",
    "~/Library/Application Support/Wuai",
    "~/Library/Caches/ai.snagway.desktop.helper",
    "~/Library/Caches/snagway-media",
    "~/Library/HTTPStorages/ai.snagway.desktop.helper",
    "~/Library/Preferences/ai.snagway.desktop.plist",
  ]
end
