cask "nativ" do
  version "1.1.0"
  sha256 "62f6f660b541821e80864e900757e43dba02f4937f847c54ee4a779ccf25edde"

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
    "~/Library/Preferences/group.ai.neywalabs.nativ.mac.firebase.plist",
    "~/Library/Preferences/io.github.blaizzy.nativ.plist",
    "~/Library/WebKit/ai.neywalabs.nativ.mac",
  ]
end
