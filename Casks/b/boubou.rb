cask "boubou" do
  version "0.1.1"
  sha256 "f6af7a9c26cb4d22107c0bd21b9500a1d9f8bbf2dd28261b03bdba5babcfd64f"

  url "https://dl.runboubou.com/macos/#{version}/BouBou.dmg"
  name "BouBou"
  desc "Runtime for local speech and language models"
  homepage "https://runboubou.com/"

  livecheck do
    url "https://runboubou.com/download/macos/"
    regex(%r{/macos/(\d+(?:\.\d+)+)/BouBou\.dmg}i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BouBou.app"
  binary "#{appdir}/BouBou.app/Contents/MacOS/boubou-cli", target: "boubou"

  uninstall quit: "ai.entropy.boubou"

  zap trash: [
    "~/.boubou/installed-mac",
    "~/.boubou/release.json",
    "~/.boubou/update.dmg",
    "~/.boubou/update.failed",
    "~/.boubou/update.part",
    "~/.boubou/update.target",
    "~/.boubou/updates.off",
    "~/Library/Caches/ai.entropy.boubou",
    "~/Library/Preferences/ai.entropy.boubou.plist",
  ]
end
