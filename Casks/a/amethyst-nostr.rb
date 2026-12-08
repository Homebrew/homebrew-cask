cask "amethyst-nostr" do
  version "1.22.1"
  sha256 "b97ef15e7d88eb9c400241f408a9039778c21910154d5881663cd00b5181db08"

  url "https://github.com/vitorpamplona/amethyst/releases/download/v#{version}/amethyst-desktop-#{version}-macos-arm64.dmg"
  name "Amethyst"
  desc "Nostr client"
  homepage "https://github.com/vitorpamplona/amethyst"

  conflicts_with cask: "amethyst"
  depends_on arch: :arm64
  depends_on :macos

  app "Amethyst.app"

  zap trash: [
    "~/.amethyst",
    "~/Library/Application Support/Amethyst",
    "~/Library/Caches/AmethystDesktop",
    "~/Library/Preferences/com.vitorpamplona.amethyst.plist",
  ]
end
