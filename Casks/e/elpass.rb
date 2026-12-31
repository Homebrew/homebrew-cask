cask "elpass" do
  version "2.0.2,539"
  sha256 "62e7e4891900ccc434ce64d29c4396246e1444bf1fbfcca74054c78c055b78de"

  url "https://elpass.app/macos/Elpass-#{version.csv.first}-#{version.csv.second}.zip"
  name "Elpass"
  desc "Password manager"
  homepage "https://elpass.app/"

  livecheck do
    url "https://elpass.app/macos/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "Elpass.app"

  zap trash: [
    "~/Library/Application Scripts/YCKFLA6N72.app.elpass.macos.group",
    "~/Library/Application Support/app.elpass.macos",
    "~/Library/Caches/app.elpass.macos",
    "~/Library/Group Containers/YCKFLA6N72.app.elpass.macos.group",
    "~/Library/HTTPStorages/app.elpass.macos",
    "~/Library/Logs/app.elpass.macos",
    "~/Library/Preferences/app.elpass.macos.plist",
  ]
end
