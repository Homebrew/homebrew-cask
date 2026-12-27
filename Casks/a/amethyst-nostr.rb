cask "amethyst-nostr" do
  version "1.22.2"
  sha256 "c97e7db79283d0410c649e7ebe205b52fe04a14c907883861af55839bb95f8b6"

  url "https://github.com/vitorpamplona/amethyst/releases/download/v#{version}/amethyst-desktop-#{version}-macos-arm64.dmg"
  name "Amethyst"
  desc "Nostr client"
  homepage "https://github.com/vitorpamplona/amethyst"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  conflicts_with cask: "amethyst"
  depends_on arch: :arm64
  depends_on :macos

  app "Amethyst.app"

  zap trash: [
    "~/.amethyst",
    "~/Library/Application Support/Amethyst",
    "~/Library/Caches/Amethyst*",
    "~/Library/Preferences/com.vitorpamplona.amethyst.plist",
  ]
end
