cask "airscroll" do
  version "1.3.4"
  sha256 :no_check

  url "https://airscroll.net/releases/AirScroll.app.zip"
  name "AirScroll"
  desc "Smooth mouse scrolling utility"
  homepage "https://airscroll.net/"

  livecheck do
    url "https://airscroll.net/releases/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "AirScroll.app"

  uninstall login_item: "AirScroll"

  zap trash: [
    "~/Library/Caches/com.Awesome.AirScroll",
    "~/Library/HTTPStorages/com.Awesome.AirScroll",
    "~/Library/Preferences/com.Awesome.AirScroll.plist",
    "~/Library/WebKit/com.Awesome.AirScroll",
  ]
end
