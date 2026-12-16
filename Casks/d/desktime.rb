cask "desktime" do
  arch arm: "arm64", intel: "x64"

  version "6.5.1"
  sha256 arm:   "497dcf0e1dfdc9bd5ea674fce691f20c9ed7f347e1575ecbc53641312ff3c46c",
         intel: "da63479af3ab8a15e78f9ed7cdd9c67edefc279efc24042def460de77791c7d6"

  url "https://desktime.com/storage/updates/electro-builder-auto-updater/stable/DeskTime-#{version}-#{arch}.dmg"
  name "DeskTime"
  desc "Time tracker with additional workforce management features"
  homepage "https://desktime.com/"

  livecheck do
    url "https://desktime.com/storage/updates/electro-builder-auto-updater/stable/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on :macos

  app "DeskTime.app"

  uninstall quit: "DeskTime"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.desktime.desktime.sfl*",
    "~/Library/Application Support/DeskTime",
    "~/Library/Logs/DeskTime",
    "~/Library/Preferences/com.desktime.DeskTime.plist",
  ]
end
