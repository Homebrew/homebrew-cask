cask "uefitool" do
  version "A77"
  sha256 "9e737e49d9851611ce627b7781c35e7251285d6646c811d6bf472f87317727ac"

  url "https://github.com/LongSoft/UEFITool/releases/download/#{version}/UEFITool_NE_#{version}_universal_mac.dmg"
  name "UEFITool"
  desc "UEFI firmware image viewer"
  homepage "https://github.com/LongSoft/UEFITool"

  livecheck do
    url :url
    regex(/^(A\d+)$/i)
    strategy :github_latest
  end

  depends_on :macos

  app "UEFITool.app"

  zap trash: "~/Library/Preferences/me.coderush.UEFITool.plist"
end
