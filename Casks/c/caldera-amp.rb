cask "caldera-amp" do
  version "1.2.0"
  sha256 "84531e0a2da8bf0773b5c6753508f8762c153057d026157ca86a5ff531cb049a"

  url "https://releases.caldera.homes/music/amp/macos/v#{version}/CalderaAmp-#{version}.dmg"
  name "Caldera Amp"
  desc "Headless player for Plex music servers"
  homepage "https://caldera.homes/music/amp/"

  livecheck do
    url "https://releases.caldera.homes/music/amp/macos/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Caldera Amp.app"

  zap trash: [
    "~/Library/Application Support/Caldera Amp",
    "~/Library/Caches/com.nextamp.CalderaAmp",
    "~/Library/HTTPStorages/com.nextamp.CalderaAmp",
    "~/Library/Preferences/com.nextamp.CalderaAmp.plist",
    "~/Library/WebKit/com.nextamp.CalderaAmp",
  ]
end
