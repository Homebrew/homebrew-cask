cask "dcp-o-matic-player" do
  version "2.18.53"
  sha256 "c03a40b3cb1feb98786d452a9e99b2c2b7ca31a7d1230de586d17b4dfb7424e9"

  url "https://download.dcpomatic.com/dl.php?id=osx-10.10-player&version=#{version}"
  name "DCP-o-matic Player"
  desc "Play Digital Cinema Packages"
  homepage "https://dcpomatic.com/"

  livecheck do
    cask "dcp-o-matic"
  end

  depends_on :macos

  app "DCP-o-matic #{version.major} Player.app"

  zap trash: "~/Library/Preferences/com.dcpomatic.player.plist"
end
