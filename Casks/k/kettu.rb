cask "kettu" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "56f5674bbf187b0ee3b40cb278bfc693b99a73b9b6bd3fc7aaf0b1c9c81f31c4",
         intel: "3a3d851b940d1e27eb57b4ea18a78f89fffa46f2c2648fe46a6a8a7b8ce1c8b4"

  url "https://github.com/KettuAI/Kettu/releases/download/v#{version}/Kettu-#{version}-#{arch}.dmg"
  name "Kettu"
  desc "Workspace for running multiple coding agents side by side"
  homepage "https://www.kettu.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Kettu.app"

  zap trash: [
    "~/.kettu",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/sh.kettu.app.sfl*",
    "~/Library/Application Support/Kettu",
    "~/Library/Caches/kettu-updater",
    "~/Library/Caches/sh.kettu.app",
    "~/Library/Caches/sh.kettu.app.ShipIt",
    "~/Library/HTTPStorages/sh.kettu.app",
    "~/Library/Logs/Kettu",
    "~/Library/Preferences/sh.kettu.app.plist",
  ]
end
