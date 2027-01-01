cask "yuzeguitarist-deck" do
  version "1.5.0"
  sha256 "af8d3b4a247a559cf2fd95174e144f04036effbec3c0ac9174a5ea5b7b5e705b"

  url "https://github.com/yuzeguitarist/Deck/releases/download/v#{version}/Deck.dmg"
  name "Deck"
  desc "Clipboard manager"
  homepage "https://deckclip.app/"

  auto_updates true
  depends_on macos: :sonoma

  app "Deck.app"
  binary "#{appdir}/Deck.app/Contents/Resources/deckclip"

  zap trash: [
    "~/Library/Application Scripts/com.yuzeguitar.Deck",
    "~/Library/Application Support/Deck",
    "~/Library/HTTPStorages/com.yuzeguitar.Deck",
    "~/Library/HTTPStorages/com.yuzeguitar.Deck.binarycookies",
    "~/Library/HTTPStorages/Deck",
    "~/Library/Preferences/com.yuzeguitar.Deck.plist",
  ]
end
