cask "macgamestore" do
  version "5.8.4,7057"
  sha256 "18f3c3624efc278344fa6ff8ac418623d68db2818a8c914e04d238f8c210d721"

  release_series = version.csv.second[0]
  url "https://www.macgamestore.com/api_clientapp/clientupdates/public/core#{release_series}/MacGameStore_#{version.csv.first}_#{version.csv.second}.zip"
  name "MacGameStore"
  desc "Buy, download, and play your games"
  homepage "https://www.macgamestore.com/app/"

  # This is a Sparkle feed but upstream uses a non-standard approach to
  # identify unstable versions that the `Sparkle` strategy doesn't handle, so
  # we have to use the `Xml` strategy instead.
  livecheck do
    url "https://www.macgamestore.com/api_clientapp/clientupdates/public/update-2021.xml"
    regex(/MacGameStore[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.zip/i)
    strategy :xml do |xml, regex|
      xml.get_elements("//item").map do |item|
        next if item.elements["sparkle:isBetaBuild"]&.text&.include?("1")

        url = item.elements["enclosure"]&.attributes&.[]("url")
        match = url.match(regex) if url
        next if match.blank?

        "#{match[1]},#{match[2]}"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "MacGameStore.app"

  zap trash: [
    "/Applications/MacGameStore",
    "~/Library/Application Support/.macgamestore",
    "~/Library/Application Support/MacGameStore.com",
    "~/Library/Caches/com.macgamestore.Client2",
    "~/Library/Preferences/com.macgamestore.Client2.plist",
  ]
end
