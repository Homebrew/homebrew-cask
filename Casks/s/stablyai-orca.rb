cask "stablyai-orca" do
  arch arm: "arm64", intel: "x64"

  version "1.4.329"
  sha256 arm:   "ce403f11313ed992a5687261b3ff2f4eb920a5918fe44a59663e550eb118e979",
         intel: "24da1531addc6c6500cf7f597c5073aef805aebe47842365cce3d2fc8b635b09"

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
