cask "xnapper" do
  version "1.18.4,76"
  sha256 "7f814957111728714268cfc0431ef33abcaa946f0b5e07ce0b9871f55fab6a1b"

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
    "~/Library/Caches/Xnapper",
    "~/Library/Containers/com.devuap.beautyshotapp.Xnapper-Mac-Share-Extension",
    "~/Library/Preferences/com.devuap.beautyshotapp.plist",
  ]
end
