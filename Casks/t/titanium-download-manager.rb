cask "titanium-download-manager" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "e8690f63c91970fb3928f1b58f515fe3fd84715fbe190e188da139793957ed22",
         intel: "3a071b096b0a92055839a06b8e2e6b876f3d8a6cbc4ef1ec1b3a3d012f4822c8"

  url "https://github.com/anondevxx/titanium-download-manager/releases/download/v#{version}/TitaniumDownloadManager-macos-#{arch}-dmg-#{version}.dmg"
  name "Titanium Download Manager"
  desc "Free download manager with segmented downloads, torrents and a built-in VPN"
  homepage "https://titanium-download-manager.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Titanium Download Manager.app"

  zap trash: [
    "~/Library/Application Support/Titanium Download Manager",
    "~/Library/Caches/com.titanium.TDM",
    "~/Library/Preferences/com.titanium.TDM.plist",
  ]
end
