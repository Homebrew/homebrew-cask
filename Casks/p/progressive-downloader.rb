cask "progressive-downloader" do
  version "10.2"
  sha256 "94578c64b7458864a380b96acb941944ebfc9bad91fefe82b13c916e34008025"

  url "https://www.macpsd.net/update/#{version}/PSD.dmg"
  name "Progressive Downloader"
  desc "Download manager"
  homepage "https://www.macpsd.net/"

  livecheck do
    url :homepage
    regex(%r{href=.*?/(\d+(?:\.\d+)+)/PSD[^"' >]*?\.dmg}i)
  end

  depends_on macos: :ventura

  app "Progressive Downloader.app"

  zap trash: [
    "~/Library/Application Support/Progressive Downloader Data",
    "~/Library/Caches/com.PS.Downloader",
    "~/Library/Caches/com.PS.PSD",
    "~/Library/HTTPStorages/com.PS.PSD",
    "~/Library/Preferences/com.PS.PSD.plist",
  ]
end
