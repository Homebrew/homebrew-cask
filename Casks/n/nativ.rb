cask "nativ" do
  version "1.0.0"
  sha256 "67fdb7c634b5d4f4119b3f24d3af4defbc2605a6bc5345a63e7d9b78146e619e"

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
