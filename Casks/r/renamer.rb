cask "renamer" do
  version "7.4.1"
  sha256 "2c9262864a3cda43d8b028fbb08e622b4009583891af408ef916638facd55244"

  url "https://github.com/incbee/renamer-#{version.major}-releases/releases/download/v#{version}/Renamer-#{version}-universal-mac.zip"
  name "Renamer"
  desc "Batch file renamer application"
  homepage "https://renamer.com/"

  livecheck do
    url "https://github.com/incbee/renamer-#{version.major}-releases/releases/latest/download/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on macos: :sequoia

  app "Renamer.app"

  uninstall quit: "com.incrediblebee.Renamer"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.incrediblebee.renamer.sfl*",
    "~/Library/Application Support/Renamer",
    "~/Library/HTTPStorages/com.incrediblebee.Renamer",
    "~/Library/Logs/Renamer.log",
    "~/Library/Preferences/com.incrediblebee.Renamer#{version.major}.plist",
    "~/Library/Preferences/com.incrediblebee.Renamer.plist",
  ]
end
