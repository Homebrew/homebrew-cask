cask "raiderio" do
  version "6.1.1"
  sha256 "869077f0d36177ba42edecc588ca191ccac9b0b3dfcc68da7abc0ef26839d046"

  url "https://github.com/RaiderIO/raiderio-client-builds/releases/download/v#{version}/RaiderIO_Client.dmg"
  name "Raider.io Client"
  desc "World of Warcraft client to track Mythic+ and Raid Progression"
  homepage "https://raider.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "RaiderIO.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.raider.client.sfl*",
    "~/Library/Application Support/RaiderIO",
    "~/Library/Logs/RaiderIO",
    "~/Library/Preferences/io.raider.client.plist",
  ]
end
