cask "meteorologist" do
  version "5.2.0"
  sha256 "97922d226da141987719126434ec5e22591a6a8fa3d51935a27fb70ec17730df"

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
