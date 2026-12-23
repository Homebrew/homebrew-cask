cask "nativ" do
  version "1.0.2"
  sha256 "d09ba7225051c682c0511b1ab0b636dca5569a746bc66c2b23d57b9a3e51a3c9"

  url "https://github.com/Neywa-Labs/nativ/releases/download/v#{version}/Nativ-#{version}.dmg"
  name "Nativ"
  desc "Run AI models locally"
  homepage "https://blaizzy.github.io/nativ/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Nativ.app"

  zap trash: [
    "~/Library/Application Support/ai.neywalabs.nativ.mac",
    "~/Library/Application Support/Nativ",
    "~/Library/Caches/ai.neywalabs.nativ.mac",
    "~/Library/Caches/io.github.blaizzy.nativ",
    "~/Library/Caches/Nativ",
    "~/Library/HTTPStorages/ai.neywalabs.nativ.mac*",
    "~/Library/HTTPStorages/io.github.blaizzy.nativ*",
    "~/Library/Preferences/ai.neywalabs.nativ.mac.plist",
    "~/Library/Preferences/io.github.blaizzy.nativ.plist",
    "~/Library/WebKit/ai.neywalabs.nativ.mac",
  ]
end
