cask "elpass" do
  version "2.0.1,536"
  sha256 "1c2be5da087f50193e59e0fab5842d188d5c6c9b6468a62d1c3981f5314f56ee"

  url "https://elpass.app/macos/Elpass-#{version.csv.first}-#{version.csv.second}.zip"
  name "Elpass"
  desc "Password manager"
  homepage "https://elpass.app/"

  livecheck do
    url "https://elpass.app/macos/appcast.xml"
    strategy :sparkle
  end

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
