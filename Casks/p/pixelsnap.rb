cask "pixelsnap" do
  version "2.6.5"
  sha256 "72a75e8be630601bb990a19c9199a1ff8ec893262e7d0714c39f2a2288c26190"

  url "https://updates.getpixelsnap.com/v#{version.major}/PixelSnap-#{version.major}-#{version}.dmg"
  name "PixelSnap"
  desc "Screen measuring tool"
  homepage "https://pixelsnap.com/"

  livecheck do
    url "https://updates.getpixelsnap.com/v#{version.major}/appcast.xml"
    strategy :sparkle do |items|
      items.map do |item|
        next if item.version.blank?

        item.version
      end
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "PixelSnap #{version.major}.app"

  uninstall quit: "pl.maketheweb.pixelsnap2"

  zap trash: [
    "~/Library/Application Support/PixelSnap",
    "~/Library/Caches/pl.maketheweb.pixelsnap*",
    "~/Library/Caches/SentryCrash/PixelSnap*",
    "~/Library/Preferences/pl.maketheweb.pixelsnap*.plist",
    "~/Library/WebKit/pl.maketheweb.pixelsnap*",
  ]
end
