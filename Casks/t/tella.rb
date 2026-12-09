cask "tella" do
  version "2.44,265"
  sha256 "a19856b6f2dc4aacab671e354acf087d43a725fd181e95391a3a65b42dbd88b2"

  url "https://mac.tella.tv/Tella-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Tella"
  desc "Screen recorder"
  homepage "https://www.tella.tv/"

  livecheck do
    url "https://mac.tella.tv/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.nice_version
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Tella.app"

  zap trash: [
    "~/Library/Application Scripts/tv.tella.Tella",
    "~/Library/Application Support/tv.tella.Tella",
    "~/Library/Caches/tv.tella.Tella",
    "~/Library/Containers/tv.tella.Tella",
    "~/Library/HTTPStorages/tv.tella.Tella",
    "~/Library/Preferences/tv.tella.Tella.plist",
  ]
end
