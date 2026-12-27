cask "stremio-native" do
  version "2.1.5,30-216-1-06067244446b"
  sha256 "e643a3b552b1e136ffc9af579e0200adc8d583837b20ef6d07b2c4949b236637"

  url "https://dl.strem.io/apple/macos/release/Stremio-#{version.csv.first}-#{version.csv.second}.zip"
  name "Stremio Native"
  desc "Media centre"
  homepage "https://www.stremio.com/"

  livecheck do
    url "https://dl.strem.io/apple/macos/source.xml"
    regex(%r{/Stremio[._-]v?(\d+(?:\.\d+)+)[._-]([\h-]+)\.zip}i)
    strategy :sparkle do |item, regex|
      match = item.url&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  conflicts_with cask: [
    "stremio",
    "stremio@beta",
  ]
  depends_on macos: :monterey

  app "Stremio.app"

  zap trash: [
    "~/Library/Application Scripts/com.stremio.pal",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.stremio.pal.sfl*",
    "~/Library/Caches/com.stremio.pal",
    "~/Library/Containers/com.stremio.pal",
  ]
end
