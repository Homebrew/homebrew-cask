cask "flightgear" do
  version "2024.1.8"
  sha256 "4f73e3c83f42de593db8d38d4a344a225896a60195936a320c64d2972f4bde32"

  url "https://download.flightgear.org/release-#{version.major_minor}/flightgear-#{version}-macos-universal.dmg"
  name "FlightGear"
  desc "Flight simulator"
  homepage "https://www.flightgear.org/"

  livecheck do
    url "https://www.flightgear.org/download/"
    regex(/href=.*?flightgear[._-]?v?(\d+(?:\.\d+)+)(?:[._-]macos)?(?:[._-]universal)?\.dmg/i)
  end

  depends_on :macos

  app "FlightGear.app"

  uninstall quit: "org.flightgear.mac"

  zap trash: "~/Library/Application Support/FlightGear"
end
