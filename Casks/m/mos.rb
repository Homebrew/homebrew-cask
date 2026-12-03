cask "mos" do
  version "4.4.1,20261204.4"
  sha256 "afe26832ecc154bf85d7c44e112f6c2baf3d6a42adcea9fed3e2603b0caf6c35"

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
