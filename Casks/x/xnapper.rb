cask "xnapper" do
  version "1.18.5,77"
  sha256 "9076789b0762f189351033079001416a672c5e385f3baf70b64076327beae054"

  url "https://xnapper.com/dmg/Xnapper-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Xnapper"
  desc "Screenshot tool"
  homepage "https://xnapper.com/"

  livecheck do
    url :homepage
    regex(%r{href=.*?/Xnapper[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on macos: :ventura

  app "Xnapper.app"

  zap trash: [
    "~/Library/Application Scripts/com.devuap.beautyshotapp.Xnapper-Mac-Share-Extension",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.devuap.beautyshotapp.sfl*",
    "~/Library/Application Support/Xnapper",
    "~/Library/Caches/com.devuap.beautyshotapp",
    "~/Library/Caches/Xnapper",
    "~/Library/Containers/com.devuap.beautyshotapp.Xnapper-Mac-Share-Extension",
    "~/Library/Preferences/com.devuap.beautyshotapp.plist",
    "~/Library/WebKit/com.devuap.beautyshotapp",
  ]
end
