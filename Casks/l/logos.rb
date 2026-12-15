cask "logos" do
  arch arm: "-arm"

  version "56.0.0.0242"
  sha256 arm:   "11f7d5543c8dff79b1d818aac3c2a196995632497cae07f31a434394b6e50f03",
         intel: "b5cee5b7bfdc66fc7dc1abd82d49db4fa69b45384a092d1d0154659868ad20d8"

  url "https://downloads.logoscdn.com/LBS10/Installer/#{version}/LogosMac#{arch}.dmg"
  name "Logos"
  desc "Bible study software"
  homepage "https://www.logos.com/"

  livecheck do
    url "https://clientservices.logos.com/update/v1/feed/logos10-mac/stable.xml"
    strategy :xml do |xml|
      xml.get_elements("//logos:version")&.map { |item| item.text&.strip }
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Logos.app"

  uninstall launchctl: "com.logos.LogosIndexer",
            quit:      [
              "com.logos.desktop.logos",
              "com.logos.desktop.logossplashscreen",
              "com.logos.Logos",
            ]

  zap trash: [
    "~/Library/Application Support/Logos4",
    "~/Library/LaunchAgents/com.logos.desktop.logosindexer.plist",
    "~/Library/Preferences/com.logos.*.plist",
  ]
end
