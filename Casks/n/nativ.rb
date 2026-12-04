cask "nativ" do
  version "1.0.1"
  sha256 "f9f275494810cf30d3230486dadae47b7f5b739e7acb272d368dab1145b3ebb8"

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
