cask "dbngin" do
  version "27.3.0,106"
  sha256 "fd8c955b079bfc2c482e90dfb16f068a5e1322ea8c224d41d36cd6a31cf2027e"

  url "https://files.dbngin.com/macos/#{version.csv.second}/DBngin.dmg"
  name "DBngin"
  desc "Database version management tool"
  homepage "https://dbngin.com/"

  livecheck do
    url "https://dbngin.com/osx/version.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "DBngin.app"

  zap trash: [
    "~/Library/Application Support/com.tinyapp.DBngin",
    "~/Library/Caches/com.tinyapp.DBngin",
    "~/Library/Cookies/com.tinyapp.DBngin.binarycookies",
    "~/Library/HTTPStorages/com.tinyapp.DBngin",
    "~/Library/Preferences/com.tinyapp.DBngin.plist",
    "~/Library/Preferences/com.tinyapp.DBnginMenuHelper.plist",
  ]
end
