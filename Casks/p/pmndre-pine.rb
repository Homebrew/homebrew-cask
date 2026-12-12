cask "pmndre-pine" do
  arch arm: "arm64", intel: "x64"

  version "0.88.1"
  sha256 arm:   "8d5b933cfacf54e62e886473d7a7dade149368c96693bb05b4eec92b2263de73",
         intel: "7b8bc3fb22a34bd8ea3dfb7c377f3123086bcea3c216a88c8ac9e01ce0c224fc"

  url "https://github.com/pmndre/pine/releases/download/v#{version}/Pine-#{version}-#{arch}.dmg"
  name "Pine"
  desc "Event-driven multi-agent daemon and its desktop app"
  homepage "https://github.com/pmndre/pine"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Pine.app"
  binary "#{appdir}/Pine.app/Contents/Resources/bin/pine"

  zap trash: [
    "~/.pine",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.pine.desktop.sfl*",
    "~/Library/Application Support/Pine",
    "~/Library/Caches/dev.pine.desktop",
    "~/Library/Caches/dev.pine.desktop.ShipIt",
    "~/Library/HTTPStorages/dev.pine.desktop",
    "~/Library/Preferences/dev.pine.desktop.plist",
    "~/Library/Saved Application State/dev.pine.desktop.savedState",
  ]
end
