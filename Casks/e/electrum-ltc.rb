cask "electrum-ltc" do
  version "4.8.3"
  sha256 "d0a4ef9939c071eea58c11036ac0bb9ba75a522fbca1056419a2c097f047a435"

  url "https://github.com/litecoin-foundation/electrum-ltc/releases/download/#{version}/electrum-#{version}.dmg",
      verified: "github.com/litecoin-foundation/electrum-ltc/"
  name "Electrum-LTC"
  desc "Litecoin wallet"
  homepage "https://electrum-ltc.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Electrum.app", target: "Electrum-LTC.app"

  zap trash: "~/.electrum-ltc"

  caveats do
    requires_rosetta
  end
end
