cask "uefitool" do
  version "0.40.0"
  sha256 "ac4fbd620a3301cd72f8f9931a796cb34da6fa4f1ca034ee30911c867b760671"

  url "https://github.com/LongSoft/UEFITool/releases/download/#{version}/UEFITool_#{version}_universal_mac.dmg"
  name "UEFITool"
  desc "UEFI firmware image viewer"
  homepage "https://github.com/LongSoft/UEFITool"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "UEFITool.app"

  zap trash: "~/Library/Preferences/me.coderush.UEFITool.plist"
end
