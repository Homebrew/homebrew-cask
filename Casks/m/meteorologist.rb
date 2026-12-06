cask "meteorologist" do
  version "5.1.3"
  sha256 "c2ed4909f164a66afa3784be7cff9d17e0b5b60a8ad415e466ee99ef48868803"

  url "https://downloads.sourceforge.net/heat-meteo/Meteorologist-#{version}.dmg"
  name "Meteorologist"
  desc "Adjustable weather viewing application"
  homepage "https://heat-meteo.sourceforge.io/"

  livecheck do
    url "https://sourceforge.net/projects/heat-meteo/rss?path=/Meteo"
    regex(%r{url=.*?/Meteorologist[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
  end

  depends_on macos: :sonoma

  app "Meteorologist.app"

  zap trash: [
    "~/Library/Caches/com.heat.Meteorologist",
    "~/Library/Caches/com.heat.MeteorologistSwiftUI",
    "~/Library/HTTPStorages/com.heat.MeteorologistSwiftUI*",
    "~/Library/Logs/Meteorologist.log",
    "~/Library/Logs/MeteorologistSwiftUI-*.log",
    "~/Library/Preferences/com.heat.Meteorologist.plist",
    "~/Library/Preferences/com.heat.MeteorologistSwiftUI.plist",
  ]
end
