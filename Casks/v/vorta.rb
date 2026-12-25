cask "vorta" do
  arch arm: "arm", intel: "intel"

  version "0.12.3"
  sha256 arm:   "6bc7d861df62136bfd2dc8a917e04a901a7920a206f66d36249f2b59277b944d",
         intel: "9682c38539e61b351fb727eed20f7e318b7409d3f323efccaa80eec8c8ea22b3"

  url "https://github.com/borgbase/vorta/releases/download/v#{version}/Vorta-v#{version}-#{arch}.dmg"
  name "Vorta"
  desc "Desktop Backup Client for Borg"
  homepage "https://github.com/borgbase/vorta"

  livecheck do
    url "https://borgbase.github.io/vorta/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Vorta.app"

  zap trash: [
    "~/Library/Application Support/Vorta",
    "~/Library/Caches/com.borgbase.client.macos",
    "~/Library/Caches/Vorta",
    "~/Library/HTTPStorages/com.borgbase.client.macos",
    "~/Library/Logs/Vorta",
    "~/Library/Preferences/com.borgbase.client.macos.plist",
  ]

  caveats <<~EOS
    #{token} requires BorgBackup to run. If you do not need mount support, use
    the official formula:

      brew install borgbackup

    If you plan on mounting archives using macFUSE, consider using the Tap
    maintained by the Borg team:

      brew install --cask macfuse
      brew install borgbackup/tap/borgbackup-fuse
  EOS
end
