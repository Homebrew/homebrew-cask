cask "grayjay" do
  arch arm: "arm64", intel: "x64"

  version "29"
  sha256 arm:   "4dd5720e6f765419c25c14aa95f8a447dbc6b2e04b7bf025001740bde12a8b92",
         intel: "a2c0f71440c7da424534056be1cc363ce17c932726e149e9ad2acdf66a405fd1"

  url "https://updater.grayjay.app/Apps/Grayjay.Desktop/#{version}/Grayjay.Desktop-osx-#{arch}-v#{version}.zip"
  name "Grayjay desktop"
  desc "Multi-platform video player"
  homepage "https://grayjay.app/desktop/"

  livecheck do
    url "https://updater.grayjay.app/Apps/Grayjay.Desktop/VersionLastMacOS.json"
    strategy :json, &:to_s
  end

  depends_on :macos

  app "Grayjay.app"

  zap trash: [
    "~/Library/Application Support/Grayjay",
    "~/Library/Caches/Grayjay",
  ]
end
