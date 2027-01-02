cask "stablyai-orca" do
  arch arm: "arm64", intel: "x64"

  version "1.4.330"
  sha256 arm:   "8496fd8d988ae765ced114e216db375cc076be3f465ef5e226eb31f4375e6337",
         intel: "e6e3c7813ea76848eefcd999a1b7794be0e55612694d6df8a8c938dc65262e66"

  url "https://github.com/stablyai/orca/releases/download/v#{version}/orca-macos-#{arch}.dmg"
  name "Orca"
  desc "IDE for AI coding agents"
  homepage "https://orca.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "orca"
  depends_on macos: :ventura

  app "Orca.app"
  binary "#{appdir}/Orca.app/Contents/Resources/bin/orca"

  uninstall launchctl: "com.stablyai.orca.ShipIt",
            quit:      "com.stablyai.orca"

  zap launchctl: [
        "com.stablyai.orca.serve*",
        "com.stablyai.orca.terminal.*",
      ],
      trash:     [
        "~/.orca/agent-hooks",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.stablyai.orca.sfl*",
        "~/Library/Application Support/Orca",
        "~/Library/Caches/com.stablyai.orca",
        "~/Library/Caches/com.stablyai.orca.ShipIt",
        "~/Library/Caches/orca-updater",
        "~/Library/HTTPStorages/com.stablyai.orca",
        "~/Library/LaunchAgents/com.stablyai.orca.serve*.plist",
        "~/Library/Logs/Orca",
        "~/Library/Preferences/ByHost/com.stablyai.orca.ShipIt.*.plist",
        "~/Library/Preferences/com.stablyai.orca.plist",
        "~/Library/Saved Application State/com.stablyai.orca.savedState",
      ],
      rmdir:     "~/.orca"
end
