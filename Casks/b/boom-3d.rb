cask "boom-3d" do
  version "3.0.0"
  sha256 :no_check

  url "https://dfvk972795zr9.cloudfront.net/Boom3Dmac/webstore/Boom3D.dmg"
  name "Boom 3D"
  desc "Volume booster and equaliser software"
  homepage "https://www.globaldelight.com/boom/"

  livecheck do
    url "https://cms.globaldelight.net/api/whats-news?populate=versions&filters[product][productID][$eq]=boom3d_mac"
    strategy :json do |json|
      json.dig("data", 0, "attributes", "versions")&.map { |version| version["version"] }
    end
  end

  depends_on macos: :monterey

  app "Boom 3D.app"

  uninstall launchctl: [
              "com.globaldelight.Boom3D",
              "com.globaldelight.Boom3DHelper",
            ],
            quit:      "com.globaldelight.Boom3D"

  zap trash: [
    "~/Library/Application Support/Boom3D",
    "~/Library/Application Support/com.globaldelight.Boom3D",
    "~/Library/Caches/com.globaldelight.Boom3D",
    "~/Library/HTTPStorages/com.globaldelight.Boom3D",
    "~/Library/Preferences/com.globaldelight.Boom3D*.plist",
  ]
end
