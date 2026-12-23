cask "cadreader" do
  version "5.2.5.17"
  sha256 "394370eccea5b90c485a1e389ebdf1027248ce976aa1f76a5bd5d00a7432312f"

  url "https://yuntu-f.kuaicad.com/app/CADReaderMac_#{version}.dmg"
  name "CADReader"
  name "CAD快速看图"
  desc "CAD drawing viewer"
  homepage "https://cad.everdrawing.com/"

  livecheck do
    url "https://cad.everdrawing.com/update/version/info/cadmac"
    strategy :json do |json|
      json.dig("body", "version")
    end
  end

  depends_on :macos

  app "CAD快速看图.app"

  zap trash: "~/Library/Preferences/com.glodonyuntu.cadreadermac.plist"
end
