cask "mos" do
  version "4.4.0,20261202.1"
  sha256 "8ae499556b33e07613e0f1090480f5aa61a6519c2e13bc672dc10489444db732"

  version_suffix = "-#{version.csv.second}" if version.csv.second
  url "https://github.com/Caldis/Mos/releases/download/#{version.csv.first}/Mos.Versions.#{version.csv.first}#{version_suffix}.zip"
  name "Mos"
  desc "Smooths scrolling and set mouse scroll directions independently"
  homepage "https://mos.caldis.me/"

  livecheck do
    url "https://mos.caldis.me/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.nice_version
    end
  end

  auto_updates true
  conflicts_with cask: "mos@beta"
  depends_on :macos

  app "Mos.app"

  zap trash: "~/Library/Preferences/com.caldis.Mos.plist"
end
