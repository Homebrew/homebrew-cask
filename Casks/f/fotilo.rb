cask "fotilo" do
  version "1.3.3,6eb00e58-e8b2-4a66-bbcb-648c0aef5842"
  sha256 "53d05f9208d226702838059184c033f2ee82b0c5d13798cd6a29fcf2addd046a"

  url "https://dl.fotilo.app/Fotilo-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Fotilo"
  desc "Screenshot, screen recording and annotation tool"
  homepage "https://fotilo.app/"

  livecheck do
    url "https://fotilo.app/appcast.xml"
    strategy :sparkle do |items|
      item = items.find { |i| i.channel.nil? }
      match = item&.url&.match(/Fotilo[._-]v?(\d+(?:\.\d+)+)[._-]([0-9a-f-]+)\.dmg/i)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Fotilo.app"

  zap trash: [
    "~/Library/Application Support/Fotilo",
    "~/Library/Caches/com.foamzou.fotilo",
    "~/Library/HTTPStorages/com.foamzou.fotilo",
    "~/Library/Preferences/com.foamzou.fotilo.plist",
    "~/Library/Saved Application State/com.foamzou.fotilo.savedState",
    "~/Library/WebKit/com.foamzou.fotilo",
  ]
end
