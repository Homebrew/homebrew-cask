cask "kettu" do
  arch arm: "arm64", intel: "x64"

  version "0.1.106"
  sha256 arm:   "f37e070121a4a05e904b1f98e188cf7f7f50b6b152abe3426b25569621d132a7",
         intel: "f2325c7f2b7e48e73463422978de5a37ffe538f76a4e49f420f6e54fb89b93a1"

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
