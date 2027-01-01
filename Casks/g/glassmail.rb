cask "glassmail" do
  version "1.1.33,60"
  sha256 "a2b88701f2e6ad3d71110ea2e9a3b69677220ee890b87aecce53e7f1ecde2c8f"

  url "https://glassmail.app/download/Glassmail-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Glassmail"
  desc "Email client with on-device AI"
  homepage "https://glassmail.app/"

  livecheck do
    url "https://glassmail.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Glassmail.app"

  zap trash: [
    "~/Library/Application Support/Glassmail",
    "~/Library/Caches/app.glassmail.Glassmail",
    "~/Library/HTTPStorages/app.glassmail.Glassmail",
    "~/Library/HTTPStorages/app.glassmail.Glassmail.binarycookies",
    "~/Library/Preferences/app.glassmail.Glassmail.plist",
    "~/Library/WebKit/app.glassmail.Glassmail",
  ]
end
