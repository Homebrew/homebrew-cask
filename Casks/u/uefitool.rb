cask "uefitool" do
  version "0.42.0"
  sha256 "7c000622668d4bae5777a2e6d11b28fb8dda69db0785656f758c0250dd0e528d"

  url "https://github.com/LongSoft/UEFITool/releases/download/v#{version}/UEFITool_#{version}_universal_mac.dmg"
  name "UEFITool"
  desc "UEFI firmware image viewer"
  homepage "https://github.com/LongSoft/UEFITool"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "UEFITool.app"

  zap trash: "~/Library/Preferences/me.coderush.UEFITool.plist"
end
